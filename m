Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635214;
	b=ZFf9rIYPyAqJgmbN7v5T49UdtzeBrQQlov7C5vM40KeE4PlKTI6Q4K7euj5rxkWrjQTn
	 pEn/yYMFUj4j/HhtDX/tiq14KjGF4MBj2wwhxKOn+r3/6wPwdv0bJPul3veYOgPTHXG70
	 FCyw41s+ZEbszqbEbOprNe8AmDQsFYgaW4drK/TLxg+ls1WCgeEzYjHx4+sTeA3deq71C
	 XINO6AJLdh5N7Pn5Nqrp3CzOmU2FUjnE2m3pkQLvTm3e0Z1Uo+8bpQKNRE6HGQwe3nohN
	 dz5rgm+ML6LjuCS+1GwtPxwWrOwV/a8Vdq8SVxKU635SFQv+u6gO7KfqzEUzd2BKT2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
	b=PCBizHIrwnBw4l4KZlQWa4LPbS/kv4jQcwS3DurqDUyiAOhsr2djZ2rCLZaYXy2+5ldQ
	 NTcbFMrzo0CbpU2A1gYXoOA88ldXGEx1ZrfrypHHF0ljs8YgRqzy6WOA6grihlZ30gVsQ
	 dsxkBS0V6tdUzc50o/yW5aEWbmR87RlBzGe6qnAV1BQT1TOlMFUx2UklSdFSAd1L1OFLf
	 i7MVxN2XG/kK1ogKkkWmM3Xlgfh4ymWv96FiyxPdO4CroFe9CDp0vaWm2dpdM1wieda37
	 oBlZyAU5TvvUyQtLEiy0HUev9I74ur8YX9UmudtNs+km3YXkz7tCIiNFI6+PKncYULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19141606A338
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19141606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZtx3678764
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=; b=RhWg2NMTLYtBB4RU
	lRgQhvWC66OidDjV0AK7RLB+OHEcucyODVIANWxirBHSoSwxX45eCztmeLnWM91T
	Qx8R5jkP64uvCkkZqzkYa2WC8XND9LJXk7mYKXh4D7U2idkiAKSYP9+z5/MNytYh
	ikDamqYAM5SaCBxttyk6DtMZ5Xh91d+hXkdBp6fwSbZ4dRw1FDhva1Ye6b0Xwkoy
	APHXRlJfSfeuUgy17+zfK1DHbjPiXGYVCDCaGra/qJyHdA+6ypFJJk4+ofS3HkLU
	NQ8w6Lkwt88B5HwCWmvhA5CHP4agV+QH5o7hfqHgH1GH0I1qS00L7dwL3LxttD93
	7/IJCg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1837-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so255076285a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635210; x=1798240010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=dnhcsMJKSh4+U3OCVkeBX8vPQn/682DNFRpNStNIbIO5iA7GCz8VekeXSz5tFrgar8
         CEKwwN9OtdDOzAV6Fr2cV5i69REl23mErW5aXqEPd3mxXHEOxE9MqQgMzThfrQmbbOqP
         9YBTbm5B1PXeR6nly7N+kfTnfQEuHqE3Vf/IBnUy+sZPxLJvc7FcYWfnQBz/Eu4NVbYb
         hh1l6rZdeMLRIfMBUEeEhpJOa8hgxmTpjYvPl7IYAfJzk4LPjMRxtJOdInOpkBVn0Jk2
         G6wvto8aSmgomAcP7iQn1MRk48QWOiTovYSGycVBmnG88cbYFXUyxTTzLuHzAWYe/mEy
         pTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635210; x=1798240010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=rkpAwkbRwxCL9+NVT2EBOKqkwHxyeX8mdEL7nXPX4X2Fe7jmY21ehf1z9cgi1OjyLJ
         kZDDhVZIdtKgOy6xvN0zKMWmPRzUii3rzPqst5Va9NVE6XcmN01H5U6JNF8Xlbopsvqm
         NPi9gvhsqDxE+1Ie9f8l6m0RuMF9d4/JUGNMZTPIvzGQZcSnpiTvuLAg/14RxbRejdwo
         EgYyde6dNnsMWLSIyuk8wzdf3slCNPBgWFRnmeM+Ip1YyawxbF+CUfa+dLhtDy5l1Z+c
         NqyI5Z6UAe/m+2wsBSQZ8QGSAkyRvDs9H0EvOXU/si4vJu6p8wnrKhqFW2PSct+ov1TS
         JTNA==
X-Forwarded-Encrypted: i=1; AL+hErGsWoTGSCt8nL83p6JLAaOl+Z+O6akGg5l+skfQsQ28NTtKmx7A364zND4gNs+anN3go28giazRZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHk4Vu/Fg3OPJyGgMYLt8KmX9faa/YS4rumwV4hln6esQ0v59UT
	dgxwsLC20AIyiyUtCDQDKMFEhsy6M0tqTBl30jWNjhN3CR6uygqRPoK9zRwKWOcwU4Jk4zHiv8G
	T9XOe4f51ybof7FcEW5HAbZ1xqXsYmMvx/X7TuMKnX9L9gwckzLZUstIOA8SLKg==
X-Gm-Gg: AZFdTZeD6Tu3Hs8OHbEiJO9MvtXew4arSlTVU/+U0BonluYMd4c+TdA7PmLIdU0HYiz
	C3IgHBp9DW7s3G60wr54RjfSvZKGxUlfGGdajQRxnLOdzbItw30Vk+C/t0+EgYH00udLg8nULMf
	lHInxVeFXed+AbVqeCCS7X/1EHo6cK0NEsWpDvZG37kScSA4ceEd1W4/0v7/cxZGwJyQW6AxiKA
	yb69zNK/fuEj03GPFcAHyFbXwpmyg+ldY8/yW1Rtl0bKbuyi4lMVmfYhU76QCnU1fc+5+rXMOut
	bzmzPbvjrNaC2ONXjIeEkNgqB4cFMl88WoR2eYbtMw4sjdklkcDlYOyzKBk9EZdtLYSR+xccikx
	/t93AhXzjNzeOrLh4ytgbtgZBRwWA45MTEdrRgfj8rrZGzFB3U6dWws5OXUluAYyz9mppAVfIzP
	DvZbqQ9WWK7ErBCr726qNTLs3Mn7vyjSowfhtQZpTgUe5K0obn4A/ULQHCv1UC+W5gFoaOh8WU
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11934385a.22.1797635210311;
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11927685a.22.1797635209796;
        Fri, 18 Dec 2026 15:06:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:01 +0200
Subject: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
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
Message-Id: <20261219-cpr3-gfx-v16-17-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8217;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jvZ+yQ4ZAOKRwoi7kztlSzBAK9MMP93IeLrgMc7hiao=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmK5Q/aHSIVYVMmy8SngkL6MnMEWT1Ycd5j
 BggmILmDQaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1ezTCACNeiwgjdsDsr4AgqFpP5jZRemMOHHKJuEY80HBPMpju8MPKZadL1eFLvdWpQNlXMwr3Ef
 ZaQYUaRvGj8Y1udHf8CJkNNmtAsRreiIIeIVWAHWJ0jPFMaZ5B/evAB4y6uHsN6qzYV79NwId/c
 3KQeHZdevpJmb3BsRh//mn6NPQs56q8KqhIL81BD17ME2QgeZeQSWVDimKf3K5Y76ay3XsZ1oUn
 cwjoXtIx4N842bHazXFzUTUEEYefD1e0xJ0ebN43lq8gFNysWsXnW878W634+nko0OaW1IRAZ78
 BBkUQmfa5hWrfFHbjL7hJaULRab9lRdSCDQ8SxIOmnYTgmDx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc8b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=nQaLDQB76sZDYK3c7YUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX249ocj08bKrs
 L4Ut5dUtN3PQXC2yXak9bW6XB+0mAGiiuhpUqR9LtQAl1WszBmgyIq3rvyHRtRCrmwkzVIzj2aE
 my8xbTsYB4QPwmYl9Rt+ml4SnclcGoQ=
X-Proofpoint-ORIG-GUID: VDUMDjwlPb7voG_EZQ5-oMy1hofTge4s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxDB9B6wSmW4F
 fhuUKE1J/cXTj/k3it2nqGzj3uvLWY8P5vfyrr7jmWb8zwN97B+cG/xYHHdMK7r8r8h11wxacG/
 PxNI/4/1x8F/mED3Gut6rRpOy4km6i0HAgkP11kagtPI26d4SUYvX4amUbDgU80MzlbcEbn+1sq
 do1TR/JGfW0eFM1kiUkG6cFKxa/IZOiinAh5ctXBoS5eK4M3I0YkWb+DQl6vLuCPVTOV3D265Nf
 h2QCmdPVuUO40IE59ASLGw/+leDKIzWVyljrRfh4HxO6H5wYi1L1Vf4FnmwLP2iLKUingsN/EwM
 LeNHDa+iqwdebRrtIcP7XKoeJlJdanT88D0VtBg1i1TWpBbDSjDqgzOylopxnJJg0P6PZu3O6F+
 GRzQneZHqFjpz9w+jtC3qVfqN3XrbPVAPRLDHNNDY2IT7ejuf9MQQEKGEOiKtaUCiB8uBU/80De
 RncK3/c4DC3AicnaJ0g==
X-Proofpoint-GUID: VDUMDjwlPb7voG_EZQ5-oMy1hofTge4s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8996 a two-thread CPR3 controller measures both CPU clusters and
the CPU bus fabric, which share one rail, VDD_APCC, in a software closed
loop. It switches the array power mux and the memory accelerator in the
APCC global block, and each cluster can run from its own LDO instead of
from the rail. Each thread fuses the ring oscillators, initial voltages,
target quotients and quotient offsets of five fuse corners, which some
parts carry at a redundant location, and the initial difference of the
aging sensor is fused too.

MSM8996Pro has the same controller with its own corner tables, and also
fuses voltage offsets for the CPU bus fabric, split over several fuse
rows, so it gets its own compatible and more cells.

Describe both. The LDO supplies are optional, as a cluster can always
stay on the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 166 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index 0c5462898a12..d678c3f6a313 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -23,6 +23,8 @@ properties:
       - enum:
           - qcom,msm8996-cpr3-gfx
           - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8996-cpr3-cpu
+          - qcom,msm8996pro-cpr3-cpu
           - qcom,msm8998-cpr4-gfx
           - qcom,sdm630-cpr4-gfx
           - qcom,msm8998-cprh
@@ -59,14 +61,21 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: phandle to syscon for writing ACC settings
 
+  pwrcl-ldo-supply:
+    description: LDO which can supply the power CPU cluster from the CPU rail
+
+  perfcl-ldo-supply:
+    description:
+      LDO which can supply the performance CPU cluster from the CPU rail
+
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   nvmem-cell-names:
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   operating-points-v2: true
 
@@ -106,6 +115,18 @@ allOf:
       properties:
         '#power-domain-cells':
           const: 1
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,msm8996-cpr3-cpu
+                - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        pwrcl-ldo-supply: false
+        perfcl-ldo-supply: false
   - if:
       properties:
         compatible:
@@ -113,6 +134,8 @@ allOf:
             enum:
               - qcom,msm8996-cpr3-gfx
               - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
               - qcom,msm8998-cpr4-gfx
               - qcom,sdm630-cpr4-gfx
     then:
@@ -161,6 +184,145 @@ allOf:
         - interrupts
         - vdd-supply
         - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        acc-syscon:
+          description:
+            the APCC global block holding the memory accelerator and the
+            array power mux selectors
+        nvmem-cell-names:
+          minItems: 78
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_partial_binning
+            - const: cpr_redundant
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+            - const: cpr0_quotient1_redun
+            - const: cpr0_quotient2_redun
+            - const: cpr0_quotient3_redun
+            - const: cpr0_quotient4_redun
+            - const: cpr0_quotient5_redun
+            - const: cpr0_quotient_offset3_redun
+            - const: cpr0_quotient_offset4_redun
+            - const: cpr0_quotient_offset5_redun
+            - const: cpr0_init_voltage1_redun
+            - const: cpr0_init_voltage2_redun
+            - const: cpr0_init_voltage3_redun
+            - const: cpr0_init_voltage4_redun
+            - const: cpr0_init_voltage5_redun
+            - const: cpr0_ring_osc1_redun
+            - const: cpr0_ring_osc2_redun
+            - const: cpr0_ring_osc3_redun
+            - const: cpr0_ring_osc4_redun
+            - const: cpr0_ring_osc5_redun
+            - const: cpr1_quotient1_redun
+            - const: cpr1_quotient2_redun
+            - const: cpr1_quotient3_redun
+            - const: cpr1_quotient4_redun
+            - const: cpr1_quotient5_redun
+            - const: cpr1_quotient_offset3_redun
+            - const: cpr1_quotient_offset4_redun
+            - const: cpr1_quotient_offset5_redun
+            - const: cpr1_init_voltage1_redun
+            - const: cpr1_init_voltage2_redun
+            - const: cpr1_init_voltage3_redun
+            - const: cpr1_init_voltage4_redun
+            - const: cpr1_init_voltage5_redun
+            - const: cpr1_ring_osc1_redun
+            - const: cpr1_ring_osc2_redun
+            - const: cpr1_ring_osc3_redun
+            - const: cpr1_ring_osc4_redun
+            - const: cpr1_ring_osc5_redun
+            - const: cpr_aging_quot_diff
+            - const: cpr_voltage_offset1_0
+            - const: cpr_voltage_offset1_1
+            - const: cpr_voltage_offset2_0
+            - const: cpr_voltage_offset2_1
+            - const: cpr_voltage_offset2_2
+            - const: cpr_voltage_offset3_0
+            - const: cpr_voltage_offset3_1
+            - const: cpr_voltage_offset4_0
+            - const: cpr_voltage_offset4_1
+            - const: cpr_voltage_offset5_0
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          maxItems: 78
+        nvmem-cell-names:
+          maxItems: 78
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 88
+        nvmem-cell-names:
+          minItems: 88
+
   - if:
       properties:
         compatible:

-- 
2.47.3

