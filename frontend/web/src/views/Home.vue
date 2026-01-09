<template>
  <div class="home">
    <el-container>
      <!-- 头部导航 -->
      <el-header class="header">
        <div class="header-content">
          <div class="logo">摄影预约平台</div>
          <el-menu mode="horizontal" :default-active="activeMenu" router>
            <el-menu-item index="/">首页</el-menu-item>
            <el-menu-item index="/portfolio">作品展示</el-menu-item>
            <el-menu-item index="/services">服务套餐</el-menu-item>
            <el-menu-item index="/booking">立即预约</el-menu-item>
            <el-menu-item index="/orders">我的订单</el-menu-item>
            <el-menu-item index="/profile">个人中心</el-menu-item>
          </el-menu>
        </div>
      </el-header>

      <!-- 主体内容 -->
      <el-main class="main">
        <!-- 轮播图 -->
        <el-carousel height="500px" class="carousel">
          <el-carousel-item v-for="item in banners" :key="item.id">
            <div class="carousel-item" :style="{ backgroundImage: `url(${item.image})` }">
              <h2>{{ item.title }}</h2>
              <p>{{ item.description }}</p>
            </div>
          </el-carousel-item>
        </el-carousel>

        <!-- 服务分类 -->
        <div class="section">
          <h2 class="section-title">服务分类</h2>
          <el-row :gutter="20">
            <el-col :span="6" v-for="category in categories" :key="category.id">
              <el-card class="category-card" shadow="hover" @click="goToCategory(category.slug)">
                <div class="category-icon">
                  <el-icon :size="48"><Camera /></el-icon>
                </div>
                <h3>{{ category.name }}</h3>
                <p>{{ category.description }}</p>
              </el-card>
            </el-col>
          </el-row>
        </div>

        <!-- 推荐摄影师 -->
        <div class="section">
          <h2 class="section-title">推荐摄影师</h2>
          <el-row :gutter="20">
            <el-col :span="8" v-for="photographer in photographers" :key="photographer.id">
              <el-card class="photographer-card" shadow="hover">
                <img :src="photographer.avatarUrl || '/default-avatar.png'" class="photographer-avatar" />
                <h3>{{ photographer.name }}</h3>
                <el-rate v-model="photographer.rating" disabled show-score />
                <p class="bio">{{ photographer.bio }}</p>
                <el-button type="primary" @click="viewPhotographer(photographer.id)">查看作品</el-button>
              </el-card>
            </el-col>
          </el-row>
        </div>

        <!-- 精选作品 -->
        <div class="section">
          <h2 class="section-title">精选作品</h2>
          <el-row :gutter="20">
            <el-col :span="6" v-for="work in featuredWorks" :key="work.id">
              <el-card class="work-card" shadow="hover" @click="viewWork(work.id)">
                <img :src="work.coverImageUrl" class="work-image" />
                <div class="work-info">
                  <h4>{{ work.title }}</h4>
                  <p><el-icon><View /></el-icon> {{ work.viewCount }}</p>
                </div>
              </el-card>
            </el-col>
          </el-row>
        </div>
      </el-main>

      <!-- 页脚 -->
      <el-footer class="footer">
        <p>&copy; 2024 摄影预约平台. All rights reserved.</p>
      </el-footer>
    </el-container>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { Camera, View } from '@element-plus/icons-vue'

const router = useRouter()
const activeMenu = ref('/')

const banners = ref([
  {
    id: 1,
    title: '专业婚纱摄影',
    description: '记录您最美好的时刻',
    image: 'https://images.unsplash.com/photo-1519741497674-611481863552?w=1200&h=500&fit=crop'
  },
  {
    id: 2,
    title: '儿童摄影',
    description: '捕捉童年的纯真笑容',
    image: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=1200&h=500&fit=crop'
  },
  {
    id: 3,
    title: '个人写真',
    description: '展现您独特的魅力',
    image: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=1200&h=500&fit=crop'
  }
])

const categories = ref([
  { id: 1, name: '婚纱摄影', slug: 'wedding', description: '专业婚纱摄影服务' },
  { id: 2, name: '儿童摄影', slug: 'children', description: '儿童写真、百天照' },
  { id: 3, name: '个人写真', slug: 'portrait', description: '个人艺术照、形象照' },
  { id: 4, name: '商业摄影', slug: 'commercial', description: '产品拍摄、企业宣传' }
])

const photographers = ref([
  { id: 1, name: '张伟', rating: 4.9, bio: '10年婚纱摄影经验，擅长捕捉情感瞬间', avatarUrl: 'https://i.pravatar.cc/150?img=12' },
  { id: 2, name: '李娜', rating: 4.8, bio: '专注儿童摄影8年，善于与孩子沟通', avatarUrl: 'https://i.pravatar.cc/150?img=47' },
  { id: 3, name: '王强', rating: 4.7, bio: '商业摄影专家，服务过多家知名品牌', avatarUrl: 'https://i.pravatar.cc/150?img=33' }
])

const featuredWorks = ref([
  { id: 1, title: '浪漫婚纱', coverImageUrl: 'https://images.unsplash.com/photo-1606800052052-a08af7148866?w=300&h=400&fit=crop', viewCount: 1234 },
  { id: 2, title: '童真时光', coverImageUrl: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=300&h=400&fit=crop', viewCount: 856 },
  { id: 3, title: '都市丽人', coverImageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=300&h=400&fit=crop', viewCount: 2341 },
  { id: 4, title: '商业大片', coverImageUrl: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=300&h=400&fit=crop', viewCount: 567 }
])

const goToCategory = (slug: string) => {
  router.push(`/portfolio?category=${slug}`)
}

const viewPhotographer = (id: number) => {
  router.push(`/portfolio?photographer=${id}`)
}

const viewWork = (id: number) => {
  router.push(`/portfolio/${id}`)
}

onMounted(() => {
  // 这里可以调用API获取数据
})
</script>

<style scoped>
.home {
  min-height: 100vh;
}

.header {
  background: #fff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  padding: 0;
}

.header-content {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  height: 100%;
}

.logo {
  font-size: 24px;
  font-weight: bold;
  color: #409EFF;
  margin-right: 50px;
}

.main {
  padding: 0;
}

.carousel {
  margin-bottom: 60px;
}

.carousel-item {
  width: 100%;
  height: 100%;
  background-size: cover;
  background-position: center;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  color: #fff;
  text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
}

.carousel-item h2 {
  font-size: 48px;
  margin-bottom: 20px;
}

.carousel-item p {
  font-size: 24px;
}

.section {
  max-width: 1200px;
  margin: 0 auto 60px;
  padding: 0 20px;
}

.section-title {
  font-size: 32px;
  text-align: center;
  margin-bottom: 40px;
  color: #333;
}

.category-card {
  text-align: center;
  cursor: pointer;
  transition: transform 0.3s;
}

.category-card:hover {
  transform: translateY(-10px);
}

.category-icon {
  color: #409EFF;
  margin-bottom: 20px;
}

.photographer-card {
  text-align: center;
}

.photographer-avatar {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  margin-bottom: 20px;
  object-fit: cover;
}

.bio {
  color: #666;
  margin: 15px 0;
}

.work-card {
  cursor: pointer;
  transition: transform 0.3s;
}

.work-card:hover {
  transform: translateY(-5px);
}

.work-image {
  width: 100%;
  height: 300px;
  object-fit: cover;
}

.work-info {
  padding: 15px 0;
}

.work-info h4 {
  margin-bottom: 10px;
}

.work-info p {
  color: #999;
  display: flex;
  align-items: center;
  gap: 5px;
}

.footer {
  background: #333;
  color: #fff;
  text-align: center;
  padding: 30px 0;
}
</style>
