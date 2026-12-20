setwd("E:\\Paper\\Nicotine_and_Sarcopenia\\6.machina\\3.rondom")
# 1. 加载必要的库
library(ggpubr)
library(dplyr)

# 2. 读取数据 (假设文件名是 rfGenes.txt)
# 如果你是直接复制粘贴的数据，可以使用 textConnections
df <- read.table("rfGenes.txt", header = TRUE, sep = "\t")

# 3. 数据预处理：按重要性降序排列并取前 10 个
df_top10 <- df %>%
  arrange(desc(importance)) %>%
  slice(1:10)

# 4. 绘制图形
p <- ggdotchart(df_top10, 
                x = "Gene", 
                y = "importance",
                color = "importance",            # 根据重要性数值赋予颜色
                palette = "jco",                 # 使用经典出版物配色方案 (如 "jco", "npg", "aaas")
                sorting = "descending",          # 确保在图中也是降序排列
                add = "segments",                # 添加从 y=0 到点的线条
                add.params = list(color = "lightgray", size = 1.5), # 线条颜色和粗细
                dot.size = 10,                   # 调整点的大小
                label = round(df_top10$importance, 2), # 在点上显示数值（保留两位小数）
                font.label = list(color = "white", size = 9, vjust = 0.5), # 数值标签样式
                ggtheme = theme_pubr(),          # 使用更干净的出版主题
                rotate = TRUE                    # 横向展示，方便阅读基因名称
) +
  # 添加标题和坐标轴标签
  labs(title = "Top 10 Gene Importance", 
       x = "Gene Name", 
       y = "Importance Score") +
  # 调整颜色渐变（可选）
  gradient_color(c("#74A3B2", "#CB73A8")) 

# 5. 显示图形
print(p)

ggsave(filename = "Gene_Importance_Top10.pdf", 
       plot = p, 
       device = "pdf",
       width = 6, 
       height = 8, 
       units = "in",
       dpi = 300) # 虽然 PDF 是矢量图，但设置 DPI 是个好习惯
