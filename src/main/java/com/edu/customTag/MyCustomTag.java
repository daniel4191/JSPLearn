package com.edu.customTag;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.tagext.TagSupport;

public class MyCustomTag extends TagSupport {
	int cnt = 1;
	
	private String color;
	
	public String getColor() {
		return color;
	}
	
	public void setColor(String color) {
		this.color = color;
	}
	
	@Override
	public int doStartTag() throws JspException{
		System.out.println("시작 태그를 만났습니다.");
//		return super.doStartTag();
//		return EVAL_BODY_INCLUDE;
//		return SKIP_BODY;
		System.out.println("color 속성 값:"+color);
		return EVAL_BODY_INCLUDE;
		
	}
	
	@Override
	public int doAfterBody() throws JspException{
		System.out.println("body 처리가 끝났습니다. : "+cnt);
		return SKIP_BODY;
	}
//		if (cnt++ <10) 
//			return EVAL_BODY_AGAIN;
//		else
//			return SKIP_BODY;
//		}
//		return super.doAfterBody();
	
	
	@Override
	public int doEndTag() throws JspException{
		System.out.println("끝 태그를 만났습니다.");
//		return super.doEndTag();
//		return EVAL_PAGE;
		return SKIP_PAGE;
	}
}
