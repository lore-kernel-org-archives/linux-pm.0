Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035820;
	b=QXk88LfMOWqSCaUYm0Nh6hiwuNuKMr6bIisPwIfGsfwv+9ZtDRBYReetqoN1TvSe0kBV
	 uIVhgeQ0SWOf15kdUYFlP87o9XgVaB768nEKaRo64Tm9HYfvAAdjEdXEYZ04J602kqjYt
	 /D2qvJQ6VCinPzZoQrOJrB9M78Ps4CbE2Dxp4tAHAggxHH7hwQAQROMg+TyjFl8auroF+
	 osx1kUeCS25Cinuh0qSNWOrVKeN/jJjHmJ4LvhumSr6eQha2HKMjXrCm3l+0yxGlK7Zlp
	 BpVXsRF16JJ7eqz1EvDSn3lyft4rY1WglXodtsPbktoc/Pns5V+6ZctBvV4wHU3dVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
	b=ssfjJ1vgbLXuEzE5moZm31x2CJrbq6fUdS/fg86Dt1bfmyZBifnE61QvLOw8iYdonAWU
	 3r+ovFAd1FsIS758XjBK+4Yf7DFjgZVvsu4tAsw29MUioXzpG8lfAFslwtB9SFYU3UiX1
	 zAK0ypCoe9DVgJ1eAGUjX7TD7lpu+/5bPpa/F8zccZyCE7cYkXHtJ3ojAm2Gd/+9p3Ow6
	 JLUVuPwhr6mIj7XmPUaoQoGI+tHrF4hy3TmrnlUT1Y6WH96qFjy8IssE7eAw1ev6NppPK
	 ku11vjhYiAS83rI7xNZyqO1MznN9RpbPbTy30p2j3VdGt+PMe4K79ZtuR1wzMkelNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35476606A6A6
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35476606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrml1969764
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KZpWdneV4n4
	yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=; b=caooa6Rc1sD/XH5hFl3DNRxXhVa
	YYMjn/Tz8830wgwBrA4KP4jQ+tOO3aD62jVvmTGqr6YJbPww6LB9GY4YXoXXKkIN
	IRCkawHXk16RtgM5cMb7sH8uDaAPPJZkgWx4Oai/oZlh2HMmJ4oVkndVWLm1emwM
	iLwJMkFn60DQPXGUMlDCpvEDXJMuyTx5svhFFbIUq10nKm8se/PZzXLsjDztH5oL
	oXkBJyGVs9+7k+y7VclSKJoD/yOkvP/zF4EGl8s5iwXKlOjTJ+/xO70tYk0inobC
	VOAZuf0cEUJi502BsjBL6JPZgxxYpAgsrjajos5MTG8GksfMFG4qMZXXolg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3q1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166752131cf.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035818; x=1796640618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=CSq1aGb8HqQuQpzzutVP7551IbMNZur4jQWDYj/8zzj2v1Wfgp5gHgYfSoTQd1yg5i
         RBHLAkhjFDuZMJ3ibLvHxFP22ccgd1rawkYVMguaS0QdLlQuhVxvWQG7dt4asuhYv+yY
         9u888FugQSvMm87mUwok0Aclk6nrMNI6J8JGAWssshHH1L4H5tcbx4o+aUVPQOzzzpWE
         425JuCezDEne3jAsHZ7oWjAGrxbnWQCK3NBPAcNj5j/1FP1BIYbGXxzuq03/7mBwdozP
         6UucMY5v39bXWB+LEEF4aDDeb4hJSWD7bo4n27cx5VJ+GqU1OtaGQ9W3EobDe+xja41b
         5ZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035818; x=1796640618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=X9g9cdHBLm/1chwhpQ2XS9R0mJMtpfaZewpcTFRIacGyDkC4aDifSzoMK4t3wlf/8K
         F/J53CrEcugnX7jO4/GtLoTKOGmdNsve5K4WyFF2jG5EHY4oaZihOS+s4d+zEk1vBm+O
         UXwtY8dd6XXOoOsVQ2r9L2F2lQEa/pA166VnF8EbK2tJaknvFIZj/EY1lr6QgC2IzW9s
         EexFZsvfwlP1PWbds12mRuslFp6E8WCLY0rM8nlFikb4cZnrwuF+z3WJg6Sm7nXeiPAb
         wozAu01RLg5eeV8Rn8hOlR4KWEdPZmckqJZJVeeqHv20KgP0mWph2WkVvCcSYySDyDbG
         jJ5g==
X-Forwarded-Encrypted: i=1; AL+hErFdvVyBwxBmWCvuZVcAXXIZH+LmSdfhiQn0ZBwEManzK7xN5e3ApWsQFuPLK8OcQdJKsk5y9gnOEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/huPu6Til3KDo51yrOsVCXhtJ/CjWWHdOEnKQbDFuVAximGMpI
	hF4pKeg1oHEIuoDQOrfAnNxbP5KRsOBscaIC4rqbDvKFhYliIGscNBOfVvl3+oHXO+wWR9B7Iac
	lp65uqCaKpfbxaqDALVl8dwTT0tzVYjpxtg+YBbfIvWqrYr/XKWhwr01GscAO2Q==
X-Gm-Gg: AZFdTZe9xeUnbpIbguWPU9F67zzQhHTeLcSl1lg5LO2VDLvF9KVipxtEDAZ5HQ9mQDT
	hwD4FkAE/u2I2/5obmgfsByF7iDGBNjoM+FPKHiPKICDlR9X/2NHnDc/dvp9xFopAfUhBi3yY2F
	o/xMXtM9z/Y2O7/d16iZG8+95xMlW5yrcZ+RZg5a+9Gxdchmk6hr9z3PaET6rvF3QLi7gOhFSfb
	SKW0CJue9SOWCXq4UMq0IgsNZNALiMcYJldUg+5KDv27I5q+w9vOchxFf1GSU6QB3ndjqEePnIY
	pZyypoLVUUajvRonkMxs9yod9kSqI9vN67KJ9GsvVgq0rGAWgjiDkCGs+zmsLq78hkxhyxAYsXD
	NRPRIIT+GFTrKIZRtc6QcC9WbVZpOV6dXCSD9wYE+KAikt+zeyk3vSH9DsGWAcOjt4XFn4dc6rg
	==
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596431cf.15.1796035818508;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596121cf.15.1796035818092;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:17 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:54 +0200
Message-Id: <20261130104955.1288089-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXw+c4h1mCij5T
 UqJlGaCNEDtqLrZwQ7eF4Y5+UJN5DSiEJARlZSUE0VNpG1pBv7jCKtImcRlT+Uy/OmRkx2VO3ar
 9vmiUuGa6i3g1BqK+Nis/YRTTCI12Mw=
X-Proofpoint-ORIG-GUID: pjNWh2JFfDwBOTRW4LRx5-3AWGrXYKTE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX02L/6zV3oyDI
 Cw43RmFIOj/RAshU1fB4To6nqtZOGVsSkwkXDm3U2+hLdKDqyOV5IPf6BdWA47sWuZDBhhmgxAG
 5DmBb+/wlhdpHBlZGyoGNU93n/Xlrq+M5yg/HYSKqw8Y02rmnvw3l5FVWdpg6Qi645BZHxKGdFA
 5AZFetZFVsO+93NorNbZTs1sJzEmmuAbjT6ZSsJTtM8j4AqQGduebVwCm9UwdkMWpLpsGR80E8Q
 HJaaPtyiwYLqBUlzPyAZ8vdqZKW/CkFYQ9EaSkmEZmBYRKsYhoFAjqnldArDOe35tiGiP5zhNlD
 eIi856qryQ/y4zBeq9iRGCP2sp8EFNlvOr2ylp61Tu/au/fBHBGz0c1KUty919CFBWa2U8ouDTI
 z0hyZ72MfkGjy9UdarJGAkwuvw1/oRGe1+HQy0gErNXCr5wwyh5qLhJyJjc9fPwyDNdtEz6rdLh
 IgYLVoHQUhIQrLaDMYg==
X-Proofpoint-GUID: pjNWh2JFfDwBOTRW4LRx5-3AWGrXYKTE
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54eb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=98FoIlA8JKhVxcQilKYA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..5c4f8c7d1540 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,68 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.25.1

