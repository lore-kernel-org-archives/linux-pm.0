Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011083;
	b=d4RLdkLMd5jBEyDQWAfA3McExQs3/V4/R0mWIoJzf7R6waK2SLG/yqWraLmw6crlTVVg
	 bvxpeNsx/wn4zOy2eixJyphXTNafNegUItQPUDSDedtuWrESQnt4ox5fpFeqJjNu4evB7
	 P2YfCBfxHM/WS2cUyEQ7GQWj/qryGKv63OQtZgBWrPzUq2STn9LIKJZYwB1yOW/ZU1FiQ
	 LFTc23fqAqiLlij2RT2B47Ivwwp6EgRHOQvGREZ8/8bmg99arsXW+br7iCp/H5VjtUDt0
	 BzjIksZOIjSmHOBdipp3fUCLhpBgIt2apbcxHISfJixwxZS22Bis8Q5x5F2ga8ffh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
	b=4Oj/q1L84mKzlOYHpOmLBqJRsF5Ucz7xfIAQdFgtToqRQ2rw3XwND9FBk5JDv8+iVPIL
	 LksOs0AZ4hVeaXqW8j55+5Kewj6HUZ6WyZtWBHODLrpQzHtkF/XTegn4zydk1TZ2GcpxH
	 ZKt/gkP9Rp/GfBEFLtN/HM/aIxnbOqe79Uc0LpJUsyp32htvqPIKKlbMNTfeTNqi77Xgj
	 T1dM3vQCYYkaTaEFU4h4iR+RyV7nR21qJ4XptjnZeTI524uoTis3xD2ZmqjiycYvGci38
	 y+TcCsfdH0pW0qcP94q6uO4xhntZyeT6NBbu5WmiBrDxZjQiKpJIyWkXURdyUsI+JzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a3J/kzHH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDCC606A32E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDCC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3J/kzHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuXqm3463869
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ljzEvr4jjo6hj32Bwjtv3w
	+JG7nXXx87TNBxLnn60iA=; b=a3J/kzHH5ekqc7+7NVmlkwIJLUq/4eAmeRa8sk
	PVvykEUogzYaH+d6xl4NK6nNzOOpB+veLX3mAEyZGo4gFF8r9xnCIMEZFDLoLGRH
	064tE9TCl6tkEDxNUz9vcAGxedA7kZCJ7p7teNfgPA7UoTovRkCeRRTwPWyqBcyE
	TJo1+Wzhd3EhcrXWkb1sBSxCWoDYlT852p8EU6Nh7JU14hUHFgHWOCjwoMr0f6ET
	AqnKtdW1wqrDjn1b8t3L/z4iJIYwvY2GS8RGT9b0jgiJK1+59Vh8FPuBK8LuWlOZ
	vQ4J4ivqLKaRm90ZMmDaoLmaPcbBpAu8iSy7e9cpFAOqEo0A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbbnt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso789550b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011081; x=1797615881; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=JgLqzMabkoYpxFEo/7+0QNGairwQi+YxmnS5WfhUPoYL0rzuX83M3PAyiCkTxzn43Q
         YzsDOqGfvXBy03BOmAnLMtE2/v4nNuU+ljOIgncVyOVeKkrU6tKreVNRSEF8DZJJYc5F
         7HPx9+JWdQ/MxG72mCMFClz9KDVojUDZ7npJcfKfrMBWmhYKhdRMbxmEV3f/KX/nNP2h
         LwPMPPgwOQQ2X8ca9AHv82YkVdENfg4yzHsI7VsFjxwikCpgs6pXyge2cmN0Psxdcd3Q
         ZHLvyT+hqXYfCHtL3Q9AytzUaWhNiZ1M7XwVZL6ROEfF9IPE6556s/rN4zBQmbTJTkD9
         aBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011081; x=1797615881;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=TuVszwztJiFbj7PXhkfD45Pucv/s1y9i2Jx7RgrID7PRke6KjdKNjtojUbt1VBloPG
         ZIltyj0oXj+0UbL2i8ll+YTqvuPCQdj9nSjlfQyxJ1uNR6HjGMbt5FUaOfT6ohsuEk3s
         bimY3C/NOxY3pzhGb1MqncC2ayKhvKbNjD/0/0nVbh9veEIc6/RISUG+nLFhK/emK0l9
         vYNwEraw2k0SwxvNAUZ8GsjF/yUcrSTgDHEtnn934iQE41LmlDiaGniBfpYvaJ74ePIO
         Ma0iBtAtRMXIKE49oRiKFNZ1UuKSLbAkAUaC95TOBA/vcecVokmSXDx8Or605MQ2GN8U
         vXEw==
X-Forwarded-Encrypted: i=1; AL+hErFZe9uzEJn3ei4TkSH0LqvmYmQhxP8LnvZbsauaFwNJXcgWENzazLwBVq4a8dZOG35kfe1t01cYLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzRFBQhEStSULvbpyxUivq0Awm5TshDnVWAIjFSg+xDznIZbvg
	nrtaGeT4VWoITjKJ0Bl5UozjOYtPEU1Tveolhz9ZTZTHDdoJtE4Pr0F1ICNSRPrq+/O41Nwm06f
	CsYCRlfrh7OP0r4xLh0oknRbEEqu/wyqlhGFcdIJK6L92kSajBMEZ1NlQZrzuZQ==
X-Gm-Gg: AZFdTZd8mINrvoNHAyV9c+qgR55Ib5QzbiUhTm7jQQGxhW2+opQrTLE6LZgmjiY7/wU
	jZa9SLu4dQISQfC4voJYsW/hcg5mDiGyA2y2ibLf70yYU6o+FFbqPVU5T0/SccIaGmYjIHB0sos
	XS0stNuIjmVXv08QV3bAOs5JudZ2WHXpr1fWfTLZCYK9oV6TQebNR8zkyzx/iDomKJWFZnU+HjU
	emogkpJYJvWSPLnDvyFLH7ov6cSXUB/yzJxA7HK2BwxKYfsMK8mQ3R9TjL0K7SLscaeyvsmIkWU
	eiZwU064F9TY0mw+RHa9hmZxTZvs4IbLtA7njY5agHuU+8y2DmR+CvVJ7aEG539Mv9UbSsaGI5Z
	8kOolFvYm6vZAe/MQiNXJjMZo8xMRyBr4jWFf6OJejt4mYzDdjUarTusOvUNpPqe+QWx7O5OUdG
	nx/aZHMZk=
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314374b3a.43.1797011081071;
        Fri, 11 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314355b3a.43.1797011080489;
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration from
 OPP table on SA8255P
Date: Fri, 11 Dec 2026 23:14:28 +0530
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH02HGsC/53PTU7DMBAF4KtUXuPKM2kdzIp7oMryz4QakjjYq
 VVU5e44rYRYwKJsRnrS03wzF5YpBcrsaXNhiUrIIY417B42zB3N+Eo8+JoZCpTiUey5r/1C2vX
 veqLU6dn2uktxuCUfBxNGHadJz8b2xLFDZXyDiNKwunRK1IXzFXw53HI+2Tdy86qsjWPIc0yf1
 4sKrL1/4wW44BKgBWPBeUfPMeftx8n0Lg7Dtg623lDwh4Lt3QpWRSiQqvWWrMA/lOZbAQH3/9J
 UZe8NCCVx1zj1i7IsyxcCaA0N0QEAAA==
X-Change-ID: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4526;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=gwFOukTbqSk4rQUGeg8lL2ReyOCY4GDupNpX0LxBeXs=;
 b=LJp59xTqoUmw6pi0uqJ07Jb/KuKV2KJnN0t7KYXMGiXGfJe5BJOEtUVVZo+1prZjYZPtwOCGx
 JeXIX1SXeVeCtB5YmxUfZJhWfhh3iGii6PanZaooNRYCeWt4A5vqe/E
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX30rrQP5Hu/t9
 xghh30mAac7IoKH6bSTnoDlQ3Hczth8vqzYFsn27dOgN9zlU41DUeowlDRNbiPJ6O/2cEI8ByaZ
 3wwvqmcZHlvOSkFt5VWjdIU8C3k+LVc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX2CXVUyq5zD9x
 vXVizkXsCyPUzaceWdFCjdC7RNYeTsuKXvFKvkU425RiZ9cjMQfoUCSS0U96iGNrcPlldOeep3h
 9VBdiUg7bRzgr25OzjWXKPnoG/MmvhzzNl8rurdt9our7ZE7ol/sZmiz2/S0pqaVcY+JbOU3bak
 YG8xLUU0cmr8kV6Wgz03tEMzZDzWBAo4JUuolKhPwBiJoEaQRgjm1exJhokg6IGwJMcquWk3Nnf
 O3tfpF8lDO3d7VDFGGy3yp0Iuru25X5NKERIyy32+vh8ezRNMNVz7JoHHZ0k1tubpHPIl0zmp6W
 9T5MInCi+HzLJdc4H4Z5wUQykXlIrIT5yRv1CRLmt/inP6k2W+J8flu3uNXnCxoDBf1QHYeJQiE
 zMcRUmaXTDZMH1yYx1FIDS8+zsCGyFC8hOUfm3IeWUc36vIQ2Ia66/alKILA4oow576LV/zeovc
 N+9PQD01NdsxYc4h97g==
X-Proofpoint-ORIG-GUID: dii0UybBovROjsKeFx62zBjYzhEsLMAw
X-Proofpoint-GUID: dii0UybBovROjsKeFx62zBjYzhEsLMAw
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c3689 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2LTROXezBIF7KgQVBLEA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

On firmware-managed platforms such as SA8255P, there is no Linux clock
handler available to determine the appropriate SE source clock, source
clock index, and divider values for a requested protocol frequency.
However, these parameters are required when programming GSI TREs, where
the hardware expects an explicit clock source selection and divider
configuration for the serial engine.

In contrast, platforms using Linux-managed clocks derive these
parameters through geni_se_clk_freq_match() using the source clock
information stored in clk_perf_tbl. Since the firmware-managed path
lacks equivalent clock information, protocol drivers cannot reuse the
existing frequency matching logic and instead rely on a direct mapping
between protocol-requested frequencies and performance levels. This
creates a separate clock configuration flow and prevents
firmware-managed platforms from deriving the actual SE clock parameters
required for GSI TRE programming.

To address this limitation, the performance-domain OPP table is treated
as the representation of SE-supported source clock frequencies. During
geni_se_domain_attach(), the OPP entries are used to populate
clk_perf_tbl and related clock performance data, allowing
firmware-managed platforms to leverage the same clock frequency matching
infrastructure used by Linux-managed platforms.

With this change, protocol drivers can use geni_se_clk_freq_match() to
select the closest supported source clock frequency for a requested
protocol rate, derive the corresponding source clock index and divider
values required for GSI TRE programming, and apply the matched clock
through the OPP framework. This removes the dependency on direct
protocol-frequency-to-performance-level mappings and provides a common
clock selection and configuration mechanism across both firmware-managed
and Linux-managed GENI deployments.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v4:
- Collect Reviewed-by tags from Mukesh Kumar Savaliya on the geni-se
  clk_perf_tbl and I2C OPP vote patches.
- Rebase onto next-20261211.
- Link to v3: https://patch.msgid.link/20261015-derive_clk_perf_tbl_from_perf_domain_opp_table-v3-0-5da1096243c9@oss.qualcomm.com

Changes in v3:
- Added a return check for set_rate.
- Remove redundant source-frequency fields from clock tables.
- Store the validated frequency in gi2c->src_freq.
- Use it for OPP configuration and runtime resume.
- Preserve exact source-frequency validation.
- Simplify OPP level iteration in geni_se_domain_attach().
- Keep level initialisation outside the loop.
- Increment level explicitly after processing each OPP.
- Link to v2: https://patch.msgid.link/20260827-derive_clk_perf_tbl_from_perf_domain_opp_table-v2-0-091697dbeb02@oss.qualcomm.com

Changes in v2:
- Add new patch to remove OPP rate reset from resource deactivation
- Add new patch to vote source frequency via OPP for I2C
- Compress the SPI, I2C and serial commit messages per review feedback
- Drop a stray blank line before trace_geni_i2c_bus_setup() in the
  I2C resource-initialization helper commit.
- Link to v1: https://patch.msgid.link/20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-v1-0-61171ab1cdce@oss.qualcomm.com

---
Praveen Talari (8):
      soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
      soc: qcom: geni-se: Add helper to set SE clock rate via OPP
      soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
      serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
      spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
      i2c: qcom-geni: Vote for SE clock rate using OPP
      i2c: qcom-geni: Use common GENI resource initialization helper
      i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

 drivers/i2c/busses/i2c-qcom-geni.c    | 58 ++++++++++++++++----------------
 drivers/soc/qcom/qcom-geni-se.c       | 63 +++++++++++++++++++++++++++++++----
 drivers/spi/spi-geni-qcom.c           | 24 ++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++-------
 include/linux/soc/qcom/geni-se.h      |  2 ++
 5 files changed, 113 insertions(+), 60 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

