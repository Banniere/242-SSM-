package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.WuzixinxiEntity;
import com.entity.view.WuzixinxiView;
import com.entity.vo.WuzixinxiVO;
import com.utils.PageUtils;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;


/**
 * 物资信息
 *
 * @author 
 * @email 
 * @date 2022-05-06 21:09:06
 */
public interface WuzixinxiService extends IService<WuzixinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WuzixinxiVO> selectListVO(Wrapper<WuzixinxiEntity> wrapper);
   	
   	WuzixinxiVO selectVO(@Param("ew") Wrapper<WuzixinxiEntity> wrapper);
   	
   	List<WuzixinxiView> selectListView(Wrapper<WuzixinxiEntity> wrapper);
   	
   	WuzixinxiView selectView(@Param("ew") Wrapper<WuzixinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WuzixinxiEntity> wrapper);
   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<WuzixinxiEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<WuzixinxiEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<WuzixinxiEntity> wrapper);
}

