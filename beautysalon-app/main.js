import Vue from 'vue'
import App from './App'
import store from './store' // store
import plugins from './plugins' // plugins
import './permission' // permission
import { getDicts } from "@/api/system/dict/data";
Vue.use(plugins)

import Vant from './node_modules/vant/lib/vant';
import { Lazyload } from 'vant';

Vue.use(Vant);
Vue.use(Lazyload);

Vue.config.productionTip = false
Vue.prototype.$store = store
Vue.prototype.getDicts = getDicts

App.mpType = 'app'

const app = new Vue({
  ...App
})
app.$mount()
