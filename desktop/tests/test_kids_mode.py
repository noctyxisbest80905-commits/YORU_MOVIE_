import sys, tempfile, unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).parents[1]))
from content_gate import ContentGate
from content_safety import is_blocked

class KidsTests(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory(); self.addCleanup(self.dir.cleanup)
        self.enabled = False
        self.item = {'id': {'provider':'moviebox','value':'1'}, 'title':'A story', 'genres':['Action','Comedy'], 'description':'A story.'}
        self.calls=[]
        def backend(action,payload):
            self.calls.append(action)
            return {'ok':True,'data': self.item.copy() if action=='details' else [self.item.copy()]}
        self.gate=ContentGate(backend,Path(self.dir.name)/'blocked.json',lambda:self.enabled)
        self.addCleanup(self.gate.close)
    def test_shared_added_phrases(self):
        for text in ['An Ecchi story', 'A title Anime Edition']:
            self.assertTrue(is_blocked({'title':text}))
    def test_genres_and_cache_rechecked_after_toggle(self):
        ctx={'provider':'moviebox','id':'1'}
        self.item['genres']=['Horror']
        self.assertTrue(self.gate.request('details',ctx)['ok'])
        self.enabled=True
        self.assertFalse(self.gate.request('details',ctx)['ok'])
    def test_missing_and_mixed_genres_fail_closed(self):
        self.enabled=True
        for genres in ([], ['Action','Horror'], ['Action','Animation']):
            self.item['genres']=genres; self.gate.cache.clear()
            self.assertEqual(self.gate.request('search',{'query':'story'})['data'],[])
    def test_approved_and_keyword_filter(self):
        self.enabled=True
        self.assertEqual(len(self.gate.request('search',{'query':'story'})['data']),1)
        self.assertFalse(self.gate.request('search',{'query':'ecchi'})['ok'])
