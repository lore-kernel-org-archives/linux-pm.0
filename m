Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835563;
	b=qakyxaa/cYpPgJzRURCtkcUSGj7nek7RrBj4jbd+6oHtWeIrEKt2lXer8ZiPIuNtxa82
	 GlBcAAFVWClfisItJQg/bjcNV/Yjikbc4RosJ0SHBkgMzDKJxr2g113LDqQ1mU5J1f9T1
	 nDu1rnUNHZs2tmrj6SHd28HkqMM99D4aXe5jkQgsDia3Nvq77fZPDS7gwLmkfW56HEa/e
	 jIGUhZ2gIZQ3ASNO8YzGy7MugCBAk/Ovp3rOsOj2MzXKjvVduqRDLuG6ueESQCLFXYCFq
	 FbiSXGbNNwSh3EpbyxDeYbTCC8jMFFSrEgUPYzdjm/iZGtcR8x/v82CdkIWlX1fKzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
	b=HxUeWQBbJC5Nzz3iQ0Rr9DURNap8YJA8AEwhgO+QMbta6jHsbxkKGrEUzMB0F6zEMOdF
	 zrF6MoHszYDQV7LtC1hMGfJjuUHpNPRxDi4PH/qtdyizzfBcRVAMbXPPtIZyvsEJuMrgF
	 izvMadB3v3L3HHEHoip6uveFvNpY08OC3/V5vdLiY4BYHFwMGFcHN6dxJXRmO7H+uB2uz
	 R0q+Lsckv0b757MB1W1AIjd0zu1OZsyf5HQ7xr1jPyactud0aHq+xB+C4bhZJl+GLMnTj
	 MooRfS7A1Rd0R2Go9Dy6pGmBswKyD590f7ImUKVaMkg1+BCYeR50DIYVu+C7v6vrukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C506606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C506606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afCC951543
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=; b=nNAzAvAK/saXB9KK
	LLjlx+u+WqFFrQZVeQjm+mb+CknKzfgVS/Hegyq9atggsJRg7AD2NkXvRfzdE0hB
	iSfpP6eE2JMpa/BtmOkw0pjqYpIwG8m6uefEWFgN7qAphG+1jNsghzCr4utkEeRF
	JIXs3xL46/8gvihno4BzCgg+Dq19MeOf1CEXpJDQkWd7a4X+7jFlqDDiEPOFI2OG
	5guNvLyFsbpgUWC0eNqex22CeQfK1X7i1NX7beSTNFLkpLUc0F5dHvIkBxbFG6gX
	yqRHobwy9EC4O0sli+YtrO7wpfmmapl8K1oq2yEK/wP5cozyWTffDQGl/cmIGFSV
	AG15hg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mvvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab915dc72so1215012eec.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835560; x=1798440360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=Z0mDEJSNnEZjZhT+OdES6XE4uWmvQaMmVEf6Urs5V7F5W4K2d6yKKf6ydMaBZizq03
         mDjTlnh/g1PH6nIchIiaUOWpMyz/7CoaLrUYKCzkQ3VVMnOe0acpkNfGn/yf3/cdULKF
         JflRIYy85MLtxrPL82YJbIbjZzB5bo1p+i+8HXvpNPnPiP4HrYFGWFdG3eHCmteNOrNy
         5UNmGA5lX5iLtuvAZ/79FOt6VHNHPpYCbD5n8875n1OmOI7jEBpGg5ZDkTX2vxE/ewpb
         Flnl6cvHO2VoDP/VgsvbcPwC30FKilSEU8bhPCTlUM+ZbPhThs/2biuc7Sgga3gqh+XU
         YGXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835560; x=1798440360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=rBk7ZjmqnhRDVykH0+lShIz+vqEdjBVBt3ArN8MgHPw7DfzE4E8IY2YyHM7Zr+6jOj
         VgtfABPzuYiQXlT7ITv1oJg4+1JnjZFabK0k8r+J6eXroPgUfjQf+JfV+X2ZcTkz5+Uk
         CFOSwLW7uQPNkDgCMjBrxX53/58QieX06z704zBSavw+LEdmMNiHVLb/2yhdPrMCQSJ9
         dLc7BlA+Ul6CZsdEpBUIY6oEEKimuH3OJeiFbq5TxC95gPTHr4DYUnwxFoTpavv/cmrM
         2QyZf8dS5fwxl1zR+wpJrI43gJadKN8Qvx+Q6vVGjfzM9ZgePCUO6SRRO8+YLoyu/c0N
         z72A==
X-Forwarded-Encrypted: i=1; AL+hErHbg0JqVb0jxjcdAGlAvIT69VrFdOitc3asDJp5yqXbTphiXLM0ZiRwfoeXQuZofx5Z0rB27j+epQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3aUmgCANx7Wxu2GOAHgTsVyZquclspxRemLRKgJFR8ASceP+Q
	h71fABLXPLALp+iZN5F6yTM30ZIIAcyk9psekRc746LO4TIiTr5jjXkIVV2EnYL2L+r0O7oar3m
	AdjzhY01RCiG6gJETI4mrsvTH+mmLMjC+VwRIf5m7FMWt0KnWs8kniP1UK5Tj8w==
X-Gm-Gg: AZFdTZftM6BiU/IBwvzoTlseqCS/rugfcDiPQZay/46zTvG7J0OZe75+yUMPcXmlKbG
	/VqMZQOPcjrO1LuiS5sM1eLpyf1Fv3xc87zVlb/eNzFKrD5keQSmNtRyWPOpzCqAlJ5ieKCUlyR
	T2r1t7iClKt0+8ZT9Na+xdXJSdv/vE+g0nSl6dGtGXLGzaujyVkPcdmw4ETqeym533CT+LRQ/AT
	vve8DGKJTZzaZWfRUxULBfkgFoqAkwqjjSPZ4lTbhR0+n/5O6bvPiOtcl9awZ/d9fi6iXktIhGc
	VLOve/3bftPxOP1usCLQ5VGU4UPecmohh4FOFud+E+GypufCokbSE77KiQkxEilqSP33Z06Lhy1
	QTSUAns/3Jnr9QAxGntoVk7jvWWODZ26hQM9aTiKJViFhYjtjV35QTKNAMePTqsz9zRplK110Xs
	sZJ0jwPDic1c4IThGSorQBD4slunFu+zDNph67xPApn/gJAQLQB4h+uRu0NESvU/gO/d/UqBnGS
	YrMKqpJgqasw5Uu7Q==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626108eec.20.1797835559622;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626076eec.20.1797835559192;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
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
Message-Id: <20261221-icc-v4-3-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: uYOwNaCx11AVL8SQMgDTIPZ9Ow-8I1Ag
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX2Gyk/SyPuYhA
 NFHzwPmha82vIzW5WCkax2R0GyqrYfZj/1n7gv5q9x9WDsnJa1mmXJIfR6t/Pa7xjpKF1bn9JX9
 MW5/5tux687Od7W9sjdA0pERaJHyNwU=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28cb28 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: uYOwNaCx11AVL8SQMgDTIPZ9Ow-8I1Ag
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXznZJnKKeOi6a
 3nNrgul/pn2QzXBPWP45eFihBjR7ry3ZCs1MHcJJIZgzqr8YVtDg6OsrgcWwAo+frALmZU2z7Fj
 +rRYOubaTy3RDuuqTTX4KN40AWXawLVf4JVRcaSVtNlCR8p23SPZMqNS1CRBDSA8O5NlailGmDN
 8I3UbOfC+kRSWZfxt2sdxbwIieXQeuFnunfFxG+C9rE5iGc3vj1hDO7jOGgq0hP79Wi6gnnDj/e
 VednvZUH6Gng0ELC6SJOmjh/vNn4Qizd/ribPSzSOdoVTe4rFjP1QSBQCcSlshyYA5HseoVu3Eh
 0I+6pMmUS9RDpLRy/+7E6nLsFIrGE8rRF1DxdzfZ54kxBg/HpGV9brlS1MLeu8jw3MEPl9D48QA
 rvIGhnHQiZnS9W0OQlgN1bLPuDnLIU+IOMo4a71Ka0cFE7MVGvHjh+fgtCpF6KyyqbT9rQTugzy
 X9KU39dh8qAqKK0lktQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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

