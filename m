Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653808;
	b=1UtD3hpvGoGIluOKo3pdtC6D4V+s/I6Ir7wRV+fbrAKfXgk75ak3Nu0tcUukd0LXxaH7
	 2C0l65UaVhnXlGzZhznIn7YYczTcI1wsKN93p3qLbYWl0Fb5q9Ysz96c8x3G0kitIhfS1
	 gEN2imGZVzN6izls3mIj+qj29fQYRFjBOW3UoVaqEO3OENKeCuQ5pD5GpuA4ipmWB2xUQ
	 QM/4owS55DyrkGv1b1IiKWodTmAR4zvrWfImeoohqjiofYeLkuoudtTR8U6fEM3eFe8XE
	 M4I8pvB2LsGOkTg9Mlrr3o6lr3aiXquYIRWJmPNxNq9Qm7bpb5eLbIvatNk4d8C0c7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
	b=Nnzq/R0SCN7iqLvk9NVYeWcmgbRCXv6SnOBnFERqKhJpsKbvsGnGNlTB7kI4iuYVnKzB
	 g+hh1B8GPIoOdp2Emw+ndZTorXLzS3UjgmaOvN7a2xkI9U2C/ZdTI7DwO+VBB1OfwEZpk
	 UQUXdC07EvGobvcexLzGmrZef5Zlxsl/Mt6bAwcfwTxjtJzpaa347MimN/4FoAAE0I6xJ
	 0nMWqndF+hT3udqhDaHSEsFHxF+jZZzEDfCxRduR+5XCxG/vSG+PVeFXy+ayhdDxPFfA0
	 Outf/DuVc46vBLBlwQs88swLg9gZfGeo8pv+i90EPwywZhGe+z4ePFK0WeYs7TNzsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAD8606A32F
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3k1XU3228756
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bTVH9+VxbJRgbXw1UWMQ4d
	6jXRFq+ciTxcvZdrCAzfk=; b=PsOcLYErttaci82yWg66pYWj3NPxNKDC49UiLH
	LU3YyAw6+wxh6mApDCiwQs1iWV22AqXZXx5MIxf7vNXPdu5smth4dcwIeqPU1oEZ
	geFf+tRCAZz/Rb6dn9OLe2OFp6fzUeX1XJmczooY7DFZu160cMEsLgv6iqB4Pc1g
	OwRrZc+AuZkYDEuP6gJcZu40aNb75fmB+qUd8kbG15cUKPk9MwAxx40OQh8shkKO
	dNOYAjYGkYMJTzIn7/J/7wIACbuDm/DrqD16yPKsK5rOMjlqGriQQSNQw/LbJAH9
	5zmi84datS0JU3A4u5s98kiQoKuLrsyzgCNL4cGkLLDnvEng==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g1pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1383731eec.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 20:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653806; x=1798258606; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=RKx76BqxM3nRJ9rWBKZl8cCR2XDTkELeoTC8OVS/J49G9agCzfnQvZ1fYJPgIyzCqn
         P+S9AE+emP4VcypsPXWs6qZzfBD2EsaAm+3cBt93pmNWH+GykMr6bh8cWjM9wWRLRSwT
         +sNjU39W40J1wa/QXr7utUi9i4/xNLcZQaqhJVHwEek0x61KGz3Lc/cwG7//6afTeUNA
         wM11ttavVyQSw0ZEFzJ/qbSM3H0s8tFW1344cxn8/QcTgugVBw9+Ij9hlbjk3pASrrfD
         5mvHh+2ttg/73wDe1wnlkLRIveLsq3ucnH5c0DDhTwsUZkxnJArIJSWiCJzoXtdudefg
         g6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653806; x=1798258606;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=I6AtzrwybBl9Jy+hyB5iNXn4ysrKjWp5muhqAA+DocW0ePhNaGsjts+yZigv0l0M08
         ZXux8B2J13SUdMmFFPzNM3INKUK1YiyC3/on/yt49TvxSBb0+n0l9hCz/QlCbA00JT2z
         QGWlWUfMZGRMtCsZWtWGNj5VVFHRlmrvDl60G+qcig38/clz4m/1whnW02OJ82SPymwB
         x63rU9AsYNa5L/M/Msi89mb8W5qCyb3/TQ9jRPIciYbhS1SiIkDAD5pxAUneEQSolL7w
         BvNp2hvq9jgn1jH9BhrYnkgCnXlV7E9rPCyfr4Y2z1SqQ2xngjnsh4OmqHX+rxlocKsY
         KZgQ==
X-Forwarded-Encrypted: i=1; AL+hErGc7s0alSCnwDJEUGyj6k6qhfet2GBmNM4KE7TKd7w50ek09mf1KkkE3u2UjA9R94TRg+8Wlixg4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDo1yo1JklDDSZCJvZFYxd8KKCfE5OsvyYf7Irrq+jmOpEKsuG
	nMusqSX2UEdxQVJSo2Sj0cuREorIjL33AzCH6nIfrL5i43qI++w8w0uRgeNNtpJZ39onUfti8Cw
	B5OX8aUWzMNIZQWKQ0ZgPGf94xp1pUvuk62NXjf8fZkV2F8N3xF/E96eb0BxB+g==
X-Gm-Gg: AZFdTZdhZ6710pL/ThSkzW7mr/z9rgki5/+UuTZHUfg98Gg00YXRMm6GNWIQ042LuCr
	m0dXU1v/SDXgsGjA4citUUE5jNdrMjgSg2zRUYejedEV7oliROiThFri3Z3eqJ6+TCI8YyjMOnX
	vbdSN9uhykVwpyliO7rMUBbDGL1SV29JUn/hSy+XwZUO+XS0jZuAxNmrWS6pG82gBg6lBYcLqk8
	VfwovSgx6dFRFJqe+BnIFLt+tXXZ34aJXjEvLMBOJToO+bcrlaoEaxwyxXEGtIH4utUwsd7wWlk
	cx1b4qKxLiPlQbdNhBYLvglQntxAfBNLvqdDR+ZeudzukGeQTF8Zjhlfl7rRCLLhwIbJZWkRnBM
	UcBiyiXrXWlwUVbsVYZDc6rPXHTt7XSjPJd9oDa90mCHGkAyWBJGMbcTRYH6IRCfF899CLv7WQ6
	nD4ce9A5n852zYADCxypMf4WJzmVs4IACBKFEcg3rdcQz1zXXWBaUFWsaXjDG2vAolMwiWaTP/b
	6+nKmTul7WAZPjFkg==
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578971eec.16.1797653805810;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578912eec.16.1797653805181;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:44 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Sat, 19 Dec 2026 09:46:32 +0530
Message-Id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAFJmsC/22PQQ6CMBBFr0K6tqZTaQVW3sO4oGXQSZRCiw2Ge
 HdLTVy5meRP5r38WVlATxhYU6zMY6RAbkjhsCuYvbXDFTl1KTMppAYBB07W8lJB3ZtKa111LF2
 OHntasuV8SflGYXb+laURtm3mhYIy8zROSoLgEbjgRomj6HqDpRYnF8J+erZ36x6PfRps00X5U
 /wqRJlQqLWRUKNUFv6g7281j9Mz/TV/+zHTBuTbEc1NMeAy8yyWUCXi/QFJOwVpEQEAAA==
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: wRhb3pN0DJRHuH-Tdxxk6xLZSXrClFI1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX+Ydqyd/c0gAQ
 tGjfieQ9WAS00kMVsRRKwVJoVTZXHoILC5av7UWGpSRllPwruFTYkIw4TV+4LokklVeXA8KS3sf
 DSfh+hNx6Ng0otY1dXuHkMV4O697YuY=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b26052e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: wRhb3pN0DJRHuH-Tdxxk6xLZSXrClFI1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXwrjRMdiIKPlI
 vc99x0VWFcgfisIitmcx9ew73MHKPiEwx6cF6fCG8VKvc8Pr5vCwRfju2RNgxQV58JJCNdXDy0+
 AkVuuJxTvR8sgaeYYkTQwv5jqtzGJ+skx5MS87zKh1I5/RtO/x/14BsaacnvpYJ3ri9wChfJ2OL
 INJ52rSGSnYb/pjuLbRkjE92p9JbBHgV0RkKghQ7TyZ+nnsEqQwGUZtlli+v7I56DM5ySqTXBKB
 TjZH8L3qMRauPzDBXoyAf+7WfCIIT+IJJMLstbXk8KE5poP0Kwg3rNWD7qiA0ptHh7s4aqkSHEa
 b/zOCtErbqgkiTAsc+Cs/0bZ51p+iDpOQ+K6ZkALg20ajRlVstFhVOaiSKlfaObAZDReJkv0sq2
 WyPbp87Au9+/qYEuPh3Hqb/r/UUEKc0FEPbT0F1meGS7T24n1P1w1DSLHZ74knPOPNgbc4RJ0ML
 My7lQPlkSgG0vt+OWsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

