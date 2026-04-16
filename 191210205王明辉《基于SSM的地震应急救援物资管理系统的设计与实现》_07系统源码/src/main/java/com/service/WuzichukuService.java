package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.WuzichukuEntity;
import com.entity.view.WuzichukuView;
import com.entity.vo.WuzichukuVO;
import com.utils.PageUtils;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;


/**
 * 物资出库
 *
 * @author 
 * @email 
 * @date 2022-05-06 21:09:06
 */
public interface WuzichukuService extends IService<WuzichukuEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WuzichukuVO> selectListVO(Wrapper<WuzichukuEntity> wrapper);
   	
   	WuzichukuVO selectVO(@Param("ew") Wrapper<WuzichukuEntity> wrapper);
   	
   	List<WuzichukuView> selectListView(Wrapper<WuzichukuEntity> wrapper);
   	
   	WuzichukuView selectView(@Param("ew") Wrapper<WuzichukuEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WuzichukuEntity> wrapper);
   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<WuzichukuEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<WuzichukuEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<WuzichukuEntity> wrapper);
}

