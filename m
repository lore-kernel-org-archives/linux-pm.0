Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710307;
	b=GdPGh9LgTIR6gpNulFb4yeshClSDfPZhweTWcBhHZ1G7pEwcsWjAQWzZK4s+aG1T6lbi
	 RCT6z6RtKlgs0u2aixOELacZwokVLkLm5nzgor6OlAYGDxveYLHnXIVKe2sN3KBJozAhe
	 XieXzq2thq525Mu3+Hm8keFUPy9Y/SM6yHDEJUFLDVH5erkLA5KPzPClxpN8PB8Ubrvar
	 MkTHiKQSjmrVpZGFo5yVsDJssBowl3KGSD6CMU4pFUTaKeUumUoyR6rG3klEvX6XBkl41
	 C+uQMKEE4pg1CaDsiZ1ioXKy1YqonB609401Rgg+ixpvu0rB8OzI1OZJ+JC4iV08IMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
	b=z8wv4C0lr7mr5Aen+Pq2qeYdQHPF08yQKsNuVvmEcIc9oaU4vLYGbF27pIOu6gWe7V+N
	 PMUPiA53PJNunCWTIpYqwTL99ksiFEYjbADi+cKei+0T39tSv/jwWm+5nOkIKth/3kI60
	 Wz4HjjbfqhOHDsH0WWbK85COcxVf7GN23TFDEVn4zFvW0av1H8kEnimVFW4v2RKXh1ASs
	 AXsvx3Yhb85zkc2+II/1F2bkgJAz+0lxg6k9LYJIv4IfZmg6GUhUI2v/eqWwX0lg7E2YC
	 SME5zWGyTcWrqhr+M7xU8VqBV//vxQz9NWsc3ig+kvnWPEEC0OWpA/D/T8AOJR0F0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fo+vLxsZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AXIx8iKU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7843606A333
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 06:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7843606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fo+vLxsZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AXIx8iKU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDbkB2547890
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 06:11:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2
	HIF1BYd0=; b=fo+vLxsZG/u9DTRuXZ2YYE7hI06cs5RjMyN8WiAmJn6ArKG0u8i
	PKsnNmDbvxciw/iUD/f8iAqWy0zvFuBU9aATLPE/ukStCQLCK7QRipqT/uj3FSv4
	UOcV54bdqJUWNLguWGz/GW/r+DPEIe7LllL2XGMpeC7pwYzPZKLnPsW14qXmlQLB
	kfAL9nrL7DyGAbjPplJ7NVfyuI7h7lXD/nqyIudVIxk5oqi/2WnO+I9lPhM7Qt1f
	yD62AxnZaETiF+G8HdNi35U1XaW6C8bo4Hw3ANEyNM35YJyPxx487aTbkrXI4SXK
	me5tRyYiaV0gQCm9SafZBZKL+Qc73ZhP1DA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3a83q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 06:11:45 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso4550028a91.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 22:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796710304; x=1797315104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
        b=AXIx8iKUgQbADYt1YjDeZYofEoePTuG3Y/zHuH7Iy/w9WNAyMYsH+RBwdMpfuu3a3v
         +fV90cIduFhtyKkI1ZTXYe9iv6TQ0UwlTwEYLh5ObDSrLjtsMX3299xa0tnZoi/9jmwe
         faAPasTSUhYMgySTBluhvxO2skiwy8Qrl9kPtqGeoBjoZbWiVOrFVN27eF3yUGKsSuVK
         buCiEPgEYJttPMZ1QtExGpZXXrSCxL7pGiQc+RoOg4jwNrZ2aoPXnOg59A1zBPvbiPMa
         JWycc50RapjqnGSZb2UEYESzkqBqqv7zMsBAoCZUErUM7Nv/9jqPaqge+2J+49rIldUX
         IFcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710304; x=1797315104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
        b=KG3ib5k11nWoMJMSV3Hr849heE0g7e86eL5yQkZ5wa0i/QGC5MPke+2dqarVwVWFnB
         IRpkNIY1Od3WCIN0hV+GHtq1hf5NovN72w7hUPuOPekvFK27u5pxiWgJAa05F42lw/Gv
         AUkm17fidOtnVcCURRDVxsKyylPEAKeCkg0QwemkjBcBhM4OPzWWZPiIUbnhio2dwBby
         vfn7Y7unPijaz6YhpLCso+xjxpzIXIwX011tW8yjKUdXxFahSVH/do/NILtcyU5hBpgP
         lDqRdHBp2JonrdPx1WwyM7XofUhCnsz6uy5o6MGIdAN2Io3CSdl5GDUcO8mAN7UIAj+v
         B+0A==
X-Gm-Message-State: AB4q+uFs3GzDC6iMvDYOSj4UWc71+8/lz3Dp0ZraQSiEc0ddRKNZUlQv
	K1Cb+iikuCzD5eibklrJAaaAws9QBGqdQkwqj6RWYjqX9hdDsbiXN1rpClqYP2fBkUyW8jPoI9h
	Ju931gNGBCHquzzRgAgbRlPo4xkUiSgXWLMEmlLt5eHJRLp8WUxiHoBT3rDzVDmDEMeNS05Rn
X-Gm-Gg: AZFdTZc11JB3HD9J5zPwOm56E4R1ZpLj8G5d9zmPS/a1P2CzIzhPSu9oXnFuz7mRHFK
	tYiUP/ZqvU+rh6bRSxtt8elvZMn97xLSxPr+NHWU65XB3l9kwWyolshA+ISh8dR2GZHx7qz8UAV
	SOzMqOVSXZexOZBg0E1xnbAha02V6OSjnf5SV03Y6t7sxHLyQ47fHKmlZuFBqYSQKq0uI6Me17a
	zU4tFdXFG2vvHBByYdrEasTOHZDd+KMOZ5pI2OWoxInyUX7xz0uhvpiIw/taxBdyjPLye9lLzP1
	YdP1hoZkBCaLyeX5YmP6NQRZHxSmPT1r91FN6mWyuumL/kyA1DhD62Ev7Jw80iFMa5E578c8l5n
	gZvmI7rsQGWuDZeFRTJFNexxbegGagNRnejgeI7TI4+95nUhSlDD6TgZTUdPLIYSgosv9yjGyZ0
	JYXoletzmG7UH4damOGhowXmqrwAF562S2er3nJpM=
X-Received: by 2002:a17:90b:250e:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b7e5d1a1cdmr4119707a91.22.1796710304575;
        Mon, 07 Dec 2026 22:11:44 -0800 (PST)
X-Received: by 2002:a17:90b:250e:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b7e5d1a1cdmr4119692a91.22.1796710304048;
        Mon, 07 Dec 2026 22:11:44 -0800 (PST)
Received: from zhonhan-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm2487944a91.14.2026.12.07.22.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:11:43 -0800 (PST)
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
To: rafael@kernel.org, viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        zhongqiu.han@oss.qualcomm.com
Subject: [PATCH] MAINTAINERS: Add myself as cpufreq reviewer
Date: Tue,  8 Dec 2026 14:11:40 +0800
Message-ID: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX3rMKtJ/f7FKq
 df5FdtF4jbFGWKOLewqXKcSpaOtCT7B4oQo21ZJkQVG7Fx1vQXPtXQY71Qku0p9vhQ9/U0JQql4
 ogV+FcppGWaqxlEU79ELp+UBc3eTd4CYDguCpkPmEWn/fiiEjehc0GbEsGezawTj8gKBte/DvgY
 +L12+LmxYohxBeh/JaQt5ymWbPqDDnbUfNClrsS9ZhVZculHERFeyUdZw9n22YjQoiRmwQGRO9w
 Bv08e1JjEMEGv8pxvUhsgmzSuJHHv66aKylS46ydGnqZO16mqjUOWtMBIKfSqSFui0N3y0Kh72p
 bhNS1HURw6RqpnZZGAitsn4IVdjYQR6whTMpH8dJm1PmpV4Q9ZOrXun0094cZLt+HAbj281eaCY
 i7l5Kh1QPeCh6KrwWuRKF2+5VKD98VK+rbooSkjnDoJ3t9O+gsTkgNqJ4RbZKqcwJEM1Jijzl83
 9evyO86qoiulk3Qu15Q==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b179fa1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FPuKlgsDu3Cy_VvjK3MA:9
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: BSAzVk2oBqwESkE6jU87HzGrJszEYDfl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfXy0vd8RERFYjz
 5M1Dr9AGPC+SQ7tGdHzsN+5jTJtBSztZefP9u1jASWcPwhu2d4+C0ZoxpAIwtKzk2U+9QBahCkA
 Fr5BE9OSY+zhjmhnpFzaal5DI8CmZI4=
X-Proofpoint-GUID: BSAzVk2oBqwESkE6jU87HzGrJszEYDfl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080023

I've been actively reviewing cpufreq changes across the core, governors
and drivers, and will continue to do so.

Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3804f6b3a5..b9f86c425593 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7085,6 +7085,7 @@ F:	drivers/cpufreq/virtual-cpufreq.c
 CPU FREQUENCY SCALING FRAMEWORK
 M:	"Rafael J. Wysocki" <rafael@kernel.org>
 M:	Viresh Kumar <viresh.kumar@linaro.org>
+R:	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
 L:	linux-pm@vger.kernel.org
 S:	Maintained
 B:	https://bugzilla.kernel.org
-- 
2.43.0

