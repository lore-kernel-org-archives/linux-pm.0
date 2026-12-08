Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729133;
	b=Ug4B48a1ThnZ2rx1NVjxjM8MgiV6MVs/3GvBlaMRhAmxkdksOupa1lQQURbSEXds9JWf
	 /gW/zABEyYYu0N4kXgkIr+Ounvm4Os7Je7/rqk4oRdxrjV+JoyNTn5Dz9Nv5RH96AEvCm
	 KFxAQGf61+iQjcQ7VXdXBmdB/l2CZENU8ZDqRHbewEXKhSS0PUH51z/ZULZLZkLBVvoPQ
	 O/m6v+/nYyD4tnZnHkbKWSj1MBGmkqhzLkwll0aNoD7qR3nzwDGyFgyw0VRgE/PNIiftk
	 2CfTGpLWK4dqghydbig3p1Fhtv1zRNDnp3AnD6TrEkhqKoXBrWSoC2P/ZezfUEp2g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
	b=v2mFPRpSWduXT2D8EXA9kNdFTiSb7yo/MdNNwfCnn8hhkQbo/aJsUopsHxfeiIT3y8iu
	 Juy0EkvQ6t07/QJSxLAXolhperOE7N3yUWpgKsRYJXTsoboCcW+OPa1Lh6PLXrprQveMX
	 sf9htPMm+93gcLLYctTG9ZxlE0/OiPn/QosFZDcYifYrIqEjg+VKBYjzT5AEn4JWxwzBB
	 Isi8HkpruO69hsMuXltwV06jbO1mCtNVAhxlcQSVcDmAtRSKmUOAZhmELLH3fe/aH6aLh
	 VBWKULUPDbfcbmQC0rOnkWHIZOm6/IoOWbSiY2tCahvrt2v/b1dI/02yja9ODTWES+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OLFJyWjd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4qUYght;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA2D606A330
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA2D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OLFJyWjd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4qUYght
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G2xU226144
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 11:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nUH+GOVYcm043IZ95YFkuMce
	XdNGp15udzCyd4OO544=; b=OLFJyWjdm8RwKcF32r1VVLOT3mXP4Dik7R9vpZSJ
	nSecwqQbbYPm6j4ol+9jUH7GITqI1f3gS2kizogt2cxdA2XnR0xp0IM2aWjlaW4M
	ZGSxa2NtncY6OOZ7CTwnOvADVc7v/9anFq8yTeTJP3foCHUA0DC9UrdjiUdvWrEx
	rNfsrj1+ACCtRd4wE3zGhNRjvxD0E/5e2+rLh04NDAZMzqG3Ty6GrnZbvmGlen6B
	55HMM29fc6GnnYus9CeeqxZ91niebeIxt81cu4oZ+fzRXJaDw+xsosoI8hSJExOm
	OPgXLPRlEifC90wV4vYaBK9lRR/i+YjU7N4x4sNejXGjsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygmun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 11:25:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so626619785a.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 03:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729131; x=1797333931; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
        b=R4qUYghtr54v0ad1Z4yLi4YKwQvV7jcoD92Xs1FmNJ2cp4Vxvx+pnJHbSKHC+9OIvL
         1D57IjQn994Sh19MqwydpGG1yPru9mzmpc1Ly+L7NG7+SbKg4sMMfWYH213kDeI8q0yd
         HgnLQrhqTFhO5pv+/tZUpCV1t0OomR77eESyALyhDoqZHxyv1uDYMYXjGahYoTPHF6qc
         IR/7ix1kOXqPHNYVnDhW/Qi8wMrs0mhhdq1o1RNa3ovQUD6lUXuh1LwuwOqA6KHhXsQ2
         RHh2lDaFQ3mgXxY/PcmRsP+W5/bp3pyt2Hjx6iU5VjEGrF4VPjmnY+8ZFJCLobiPPp41
         wZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729131; x=1797333931;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
        b=BDgzP/qPHszneqPVGVN47qAmT4ZUReJfd1KhkrUuyCZGanBZn/O2hUXV6/lGmskd1/
         YZlMZ5htOMwojxaWCpSukB7rqrScVR7qrxt1j0Si84wb1XfYMBMg/FnelCY6X9pwCbIW
         //wE+9OSI88FT4Pwh1ubGqkyxHxZkzWYlHyWBhUP/oMyFAF//7PFJBk8HFrGLdzm8KzC
         ieFEVugyBDqF3ZwRE7YqnqtLcO000VPZiXS0thMdsg3xrhvR/BEAEj3gnnBOfbFhta8M
         mM/gxNJ22AY3hhRbufGZRYApm5ssnJgVh1dhv0pYTISQeaLkhbo8yz3c10JTPPi96bYr
         H17Q==
X-Forwarded-Encrypted: i=1; AL+hErHutc2LNyhwZBo5PMo+hqZ0f7GDGImi3ecpKXH81933BTvyVTgwzJY1AhO59PHSxW6hPKItR5jkhg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6X9i/fQuFnXumvAYpWPl1eGrF/cbKdzBCCapotvXCNWLZpLpW
	qt9LIsO7UtowLgn9ddMlu7Q8LcdDIhNf7QJiAKAawblWVEtyZYx+HuXnKskwDGJ3QMvCVILZjoj
	5VVDb+qNYpKhEJ9FxadAU8cvkw6D/m+AVMpzYIn8WadFmsZx0jORF0QE9cnn34A==
X-Gm-Gg: AZFdTZcNUAYJALju7P5gwpxUnTdWgTvcoeQr4Jx69NamVZkwgweB59Vz1ySz4d3tFAX
	6OvFr2MBS8B5xOzk0aIoGNDzZ47+SZAE41C3mLi1WlGA8sk8d4ILyeGOujk5UxmQQqhtbKvMqxF
	I8xCTMrcBQV00U0cBDfUyzee0jDHTz/yEzKyVyKaRUseOFOEDF5wAP9WLU1Jm0RVPxE/ePVYjs0
	YTOttAfbfnFMAo7QHYTFkyEBw8NA+SbmBK69AHHP2L4Gyd3Z3qF4DPPpcpi0v/tsPKYjtCDmUyZ
	vb+gjyg29uWly8le42nbfQ48E0QH1kFdEKkDVqlWZWxShVlaI+W8LCsPmbXpXxSFUzashZEel4n
	wLSLs9W3BF1UDPDghVWaNNyUo5QG8jPKLJhTR1pVrxmrQq3qRkgZ3/H8xq6kFWg==
X-Received: by 2002:a05:620a:2586:b0:93c:6e1d:96af with SMTP id af79cd13be357-94a82e04ce2mr2119602085a.49.1796729130811;
        Tue, 08 Dec 2026 03:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:2586:b0:93c:6e1d:96af with SMTP id af79cd13be357-94a82e04ce2mr2119597785a.49.1796729130147;
        Tue, 08 Dec 2026 03:25:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm71461555e9.9.2026.12.08.03.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:29 -0800 (PST)
Date: Tue, 8 Dec 2026 13:25:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: add RPMh power domains for
 Seca
Message-ID: <lms7q2blvqaunqm5bu4ery4h23czorv7ylk3jektthgdrogzmc@wfjiclysflr5>
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
 <20261127-seca-pm-domains-v1-2-013c28eafc5f@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-pm-domains-v1-2-013c28eafc5f@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX6MT3FN052WJh
 ju5Bj0VbDk4OSZ0r+20I37wijvARE0CPGhHMJgVBLpNQafY4+Ay3Wn97Cv9PUhIGLPIxK1SPrEx
 103AgYYhRmXrMzEewZnvhpm1ysljHv3xQ36lDbM8k5schODoGAgmSeT6fH1GKLszMBsdrRbNwFI
 pIF6t03j5dN08FnaoEol43mt6dg5Sv5+R4kZCuRrZJ+UvRAwY/jExlaEPLmgDtV2Pw+mjmaFCK1
 S1jl6Qyo3mJKXom+WjonjiBt6usLlepLqQx5y3nv5Gg9As5xndjmKcmlQrj0Y4vlIc8Tq68SDaz
 emDikFCzRn/lzdrO7sfWvvqB0etofrdJrugfUwgkqkXtmpnKYV173GTyiF1bQIAX3hhsH2uMEza
 EJ5KAicUJI0z8UfCKWdDqJ0OBosIcwJMd8nalbhNGe18dvTlebs3pU1njB+ypHWTDQ3fZqPQWoj
 /JXwRRVoUz9s6XLGOpg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX0jxNAq2ZvMEJ
 yenEnV3N8fIp8zWCJWrJPY9xw+bXN0u2JzLWqjkzTrpnDMnr8KTlkDodTP9xEVP38JtbYrXF9ko
 g8bK+VxBPILvf92IU966cGEIgX7NiNM=
X-Proofpoint-GUID: 8lRINSf89LJTD8vuoSerKH3TbfTvgA1W
X-Proofpoint-ORIG-GUID: 8lRINSf89LJTD8vuoSerKH3TbfTvgA1W
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e92b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=yASAv9kzjVthiatxTVsA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

On 26-11-27 12:43:10, Bartosz Golaszewski wrote:
> Add the RPMh power domains for the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
