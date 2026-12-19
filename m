Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653824;
	b=YR8EYYBCGY/V/aljQlGRv1aGEUyz1lkb5qUEJupq8eSPnDtnjBTapylH9bFwWgzyK+2A
	 TRYNREhODcZ2NmFs7tQxCciqyD06XPAnluh0zIJwipupnydFh9zCXTZxHQbGQYjH+wln0
	 3KAOaPekqTqWbM3rKliWhzvE5RstfuxbZkl5iyYfoJTT0C3NcwTljEB/lXC0b6+Htaret
	 EC+c2zw5EP4EMQubIWMfI4UoKcN/UTSNE1UWGWqeuJD+GxBjjjVyU9Hqx0Oc6L+/x0iSf
	 8VpHUy4uyrzqqlF7MlAaOVoBxgPEVo0dv9M/K8CM3foYQlcI6oT2+esAJ9+dM18M5XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
	b=UO3WvUjolwlsIg80JgOR2AmdjmhLbOTnZ7/hMwvGPe3ugvAok6w574n4F3fRqt6jEZgf
	 DUNzgwwnPWgQND/KW42ZUNfYWLmrcW8SWOlvj+ZpXFKlIGqRsaG+bT9RGAGyPFrsAlEs/
	 cRNUolngBIuUCn64Hip5jHuWBxi6QC1C25uGFFY78PmurFX4jekK4N6r6BfHpHFfzHUeg
	 /ZbXamX2ScHX0Du62FvRSsLbjfu1Y4pfrluDW9U3n+8nfyfYZleExd/ptrpqUdA7RfUK+
	 6PPPx/fa9phjYX5ID7AdqrVVPB5E3QsoNLf7jI7Qz3wIL/nFJG/R2DgssMxKU3n9XIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AE2606A332
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AE2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4Bm3N2387823
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=; b=MaRcdfyyCveqPRpE
	pNiwHkMcP2fNDaQb7F028+e4DSHQZWcxO17g6iZ/R08j7rH4c2IJ/Oi5jJPPXCcj
	TruLqZHF5SCgNVJmX9xGiaw3C5KLYx7HzWAqTvS0afG5yBk2xn9I7WTIqyw7mrfT
	n/HD7mYjaiyQOGMXmCFtrgaoitnq9v7+dMe1iTFj3qx8O/tdcwElkEv4uh8w7Hu2
	prMtsySi6Ho/0BlpxUqEAJjjZdPztz7HFTdN9xlxggbY1ppmRdeACzUi5GhwV26z
	Lrtpg21YW6OgOSp+uz1IYNvoH1sTetKWz3lODXOIRwNvQN2OXiRozQgoXK3AEnFP
	8qjg5w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf80bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:02 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so4341513eec.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 20:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653822; x=1798258622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=J6AQ9dTi/b4GYFkmeFT7Qhpd/xKkj+6VUhRwwAdnLS5WqXBYLSaNlQI3vqL5IYilBB
         swu1vORJ2sI60KuqPu7dUY+qF71CZC9KqqRsicB6y78Jaczb5ibg879ECjNoG4bJ11Oq
         mupKQWtk9ZZkBdfYohJrcdz2661SVT4VaRabSVVK2qLHlpY71nmIlRzTUFQNMfZHbc6j
         40YpVnMDV9Fr/e6wrbebqR70dFo2P6XYyNpfDNCXTdhOHw4QvRyRv2Ukz2Xi7/8xGx8l
         yHZAfSAXHVBN0J0ipNJdOxvqW7MGOgYKL4Nayu+z2slstXzz244tVAQ1wRDQkD18kSA9
         xoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653822; x=1798258622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=nF4tkePSCCxSeAbob+nn4cUKgs/NSN8aSIoLa8hpyoc5tKjwPgX2Yi3j/OKa14U5mv
         36Kh0wXPZISFG92L0mgtF4JipP2QVuHCI76TpYqH0oVlx1+Nwp8AhaCY2ftCHt81QHbu
         5hvps3PFCBtAW65qTnkdz78KEmUopuej/gu5QSjnHpAW38K2kpbXnnGoZam/TnLU5WA+
         NYCVd/BKdLiWYJSyrrSTi5cMa1jEVxMoN2ufKpTu4orGmtReGCaD2BgmIW9kZO7UzHqI
         1woiRQ3Haw4aJKYCul7xMYNHLOAiCqXxXS0snvbd7LXI5lguBxgFLEFbEORY6VNfiRYC
         pxAg==
X-Forwarded-Encrypted: i=1; AL+hErFfvC8LicbxPPV9JCNwAtCz+RpSfaY5J7ZR2NZNdd2jYKPwiyCxMH3vKF71f/t0UrWXk5AIfv+i8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0YKGVw0TvEPbTTSoERkvsdzHX68QiaG3JyFxVJaxntcxuF8oo
	fEr5ENRO1JRRUu6NdVqbln2qIZQpqICVZ+L6DrRuGvxsf5m2BQGubmyAX/EfMusOqAiiwREr0v4
	AP1crdnuzgoH1dqS3eEJY8fAtzWCIWdcZXY/OyboTE4sNzXF8zCIvZUZ7lknVhQ==
X-Gm-Gg: AZFdTZcLkHIi2gRWq7v2ZK+Ba9ggJ/AzbTVtT2j74ns1wAVQZNjPN7ZkvR2sZTWf2JF
	SLMiY7pLik+Ck8EAMbzQwwl4w/AGRQk2lZAZqFmDM4+7kSt3MraiUU1/vg8V/qpmcYmBQdRcIT6
	0RLednOmuv/Uu8d33HBlut2rQi7Bo7zLQsDiOA3p3XILDuEDMoFEeu+wmxz9eEnu4vhr3JECmEM
	WGUok4rdsWq/AGFieUHpz+/cXtjxpEYn+TtojvBCxC/j0gqI6KT/05if4vE19ghT8xnC2aDeh4S
	iEkEkMlAJpFKNaivqmzVQ8DFBtcetwU0SUO2nZhUpM3Q7QojeexRX7qNYJzUm+FvAMa0qjtp6H9
	MGlKrVmlKNW2CXn3gWrgreBUaCZhSBggm693hxaVJ/dDbsmWEDq7uaL4D0+uDvUNlaEcwH4atJX
	1I3J5P8NgDAJ2mMG1fSqQvllYqz4au5qbESIdF/3KhqoG6OSTfgGQ9cNSoBZ48Cx5NYATSTOqVF
	KzqdS//pjJARSbXmg==
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323640c88.6.1797653822256;
        Fri, 18 Dec 2026 20:17:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323600c88.6.1797653821790;
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:35 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261219-icc-v3-3-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ATSbuktuPfYqzchcACF7rSEYZiiqzgjL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX1z6hrJxEO4Fz
 2WiHaeU8chYuMt1368U2kEls9cI5mL9PZFH5aEqA16VRrwT2JovCLoZIYPUnV/qum2BF3AxzwCq
 NEMbE2IaGXPyDLPF9q/jjXbB2an8f08=
X-Proofpoint-GUID: ATSbuktuPfYqzchcACF7rSEYZiiqzgjL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX1wgW9Ys38a2B
 WWgk05Ddu/+NFtPLnkjcUVS0p8gmkGgbY3nDByPJvCkJhAo4MzKp9D0Qu8sQ6suj+MoMedbP1e1
 T46U0JbU/Nty+BrlMphZObl8xgiukFWVKIkZT1re1WfeIjT/8JHgRb5zDxzYRBXEwj5RleCvFA8
 tjknXbjuoXl02VlGRFj5AEqtykIHosRnqQo46d4sEcqL/ph2eZBc/U6ohclrIORUS6oEyb0HUnh
 ETFWp5A5h8x5GatO4w0jRGJPszP32laSxw5UK1fTNjGJVIBw3wM0U93OscBOGtPZO70/IYv4Yj3
 e4z8xRqgRmxv4Hy4FpQ/DQJJpvoki3J9Cud4utCiFKbL0+ooLlGaEGk1yzAQ1o0szHg5XM1SQyu
 ZKwat9erweVu7T/6p3YupC0Xnp0a0dQdfZOazJQecXzKpxGWMuEZDLz9hhgxys/xJqjcGnI3PG9
 9QYace85y4zBBEib+hg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b26053f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

