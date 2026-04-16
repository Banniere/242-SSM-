package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import com.entity.WuzishenlingEntity;
import com.entity.view.WuzishenlingView;
import com.entity.vo.WuzishenlingVO;
import org.apache.ibatis.annotations.Param;

import java.util.List;


/**
 * 物资申领
 * 
 * @author 
 * @email 
 * @date 2022-05-06 21:09:06
 */
public interface WuzishenlingDao extends BaseMapper<WuzishenlingEntity> {
	
	List<WuzishenlingVO> selectListVO(@Param("ew") Wrapper<WuzishenlingEntity> wrapper);
	
	WuzishenlingVO selectVO(@Param("ew") Wrapper<WuzishenlingEntity> wrapper);
	
	List<WuzishenlingView> selectListView(@Param("ew") Wrapper<WuzishenlingEntity> wrapper);

	List<WuzishenlingView> selectListView(Pagination page,@Param("ew") Wrapper<WuzishenlingEntity> wrapper);
	
	WuzishenlingView selectView(@Param("ew") Wrapper<WuzishenlingEntity> wrapper);
	

}
