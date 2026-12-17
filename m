Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477240;
	b=vUCHbLHQHwjyvN5Dc37NliMwA3zV+xj8yHOkDnBcauyh39lK0XUjnEWiaNEo6XXpfZHJ
	 VLu7pqh+LNBs6144EuaApNG5e7bQwce3hxaHndP14tKMLCcy+ZLq9oi1SMwrSC4ZFZ6W2
	 Nt4IOZ4KGdhR7tZ/8QqaV1P3HOuPwVpReyfWomMOc7GlTPGwbUbuMC+OOuUMolCxq/AUm
	 i+ztKs+jcD06rHpmZZlpYfCiHQB5LVs7it5BA4OPq6LxBuNUl5/25o2mdpPR0O+ui3scz
	 dzEs3bmT7aJ5WuHUWehijzGsQDkJgoDzBr3EbTpK5rIpvmtR87x7Dy7E1AG95gwaxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LokauQVxQvvKfA8hfoNj3SoWkiC4m1Krd/3NCA/yBTc=;
	b=xAq+HRyQiK7tpPQMBCYWe+kIlHKkkE1NInemazFUv2Z4z5qUmJt88N86rD3ufaNqS13i
	 hH+GQWcSYsubleC/S8tsqT/m/zdV6BQu9/a+rWa7T6Rq/mePCt9vjTgSseqYkpChyO11K
	 zUK+7bG8gxNc/cLhpDL06quwQuMG2l54AtwXCXwVxnxre8EB9TQzyF67uahkqF+BkrfL/
	 ADTY8Oy/kdv8B/zj24c8aNRBdZuGLdiFwMHp/ZCA6A8ry8sYPREOAMkJrh96OTknzkp5i
	 BoBHUnw2GAes884hjT1JOdi8fZC3zxL9WXMcLeXxxkNg8Lk87iM0IiJK3+O1sqBy7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gO18f4R0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG79fjPV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F502606A324
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F502606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gO18f4R0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG79fjPV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuVwV2547101
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LokauQVxQvvKfA8hfoNj3SoWkiC4m1Krd/3NCA/yBTc=; b=gO18f4R0IRfgzj38
	XTJmx+yS37M7zzgOxoBUYNJgXmWVXqtOh//PtcFsVxksOQ6U0PW8msL12Z6zmT/R
	XzTHrzDTBUZo9dlgcwxfZsRkcnXVXqirs0fgukQkfRzzNQwuH6SBrn8mv+C5Qt3s
	+6edS/JOvk/Yn6v5wSzQZ9K+WVOKTegVBZCoTzCcHckAioQFwgd2IP9qrczQMA78
	6THSpP22Nk0wFd1YKYdRyHO1TRn8FTdf4nxIvWgC4R/vMqyHvps+CwzRQ8DT5Roh
	Mxps48nujVbUzVNwwUSkxTNuq5SbHEtrXQ+qftWCoEg5KFM3WW6iQSrm9krXdrnI
	D3GTCg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9sfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so39205085a.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477238; x=1798082038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LokauQVxQvvKfA8hfoNj3SoWkiC4m1Krd/3NCA/yBTc=;
        b=cG79fjPVD49y2IgXQEyMHPfVrUCRwqCZFfjcryW37BFuM23fnHZY3LRfM7srGQlg5T
         392ti2BVug9e1q7sIpek+gsL9nwVxLQXm1Pq6f9YoZSXwctuPKn/01RKg186pBdjZfL9
         XK0/ukjAtTUAVRnfv77hTaZojd6b3DCa7uGzGOXI2BGsku3C33I/TJwLg7btZyZTbz8M
         hpnfVe18XePOvJnRC79jxk/I3buPVRE7/lw69dQKrxscihk7URg7zVfWjkc0+FbIxfgW
         aqhuk+L2SH77QVepWTffmM56JUO3W58H7745aRBwN9p1Boi8I/MDWID+I88Ld1UKIkYP
         zEbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477238; x=1798082038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LokauQVxQvvKfA8hfoNj3SoWkiC4m1Krd/3NCA/yBTc=;
        b=05foKVx7ANVXRfb8xeGpCHf0TUymHXpItiBZvCiFjSMiDb5QUKxdiyoKroat4Hf1+S
         QTXgzwHFFtyeymrS2r9LLaQLV26Uoyho89jAPKGAaGxPHMog7M2LHeuBsVdXE3GbNfXr
         1D0ezDX5k1dP5UpKqD+jVx7xqw0X3capxG9QharM1gGr5s+0sBoYQgR+VIZ2Q9yKkUY1
         GDy0IB8W+G19KuChJmCAbPNj8bwKCRUXrZLDUqGPREnHb8eNDeXOPGvyig/KQCoDYxUE
         rihgIddQN9w4opT+GYqhyjUVPl7aekGrMOMBMJpKhGKB22wGhfICdu4NRV9rdRVmiezg
         cKuw==
X-Forwarded-Encrypted: i=1; AL+hErF8g6FGD0Tl+/2yc20nL2Zm9CxzpPrPV6pkY1FRu9nhWKsax8tuVCeIixd9E5dw9MA9ppD/nb/L0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNn2DoJODqVcnvLrKARY8aqhlub6Uv5/SkritU8zKzgGoljTC/
	02uO5UltcYYzmMmuml4APeQhn4C66MitpE3KcU9m/I0GkdkZmNez7gs6NqOv1SMY2OB7GtIHJIy
	QyH97YTUuHIZtprSkMOunGRRO5CHxbiCimgSHxWW2zWNcNNRwWH5N6uFnK1fVsg==
X-Gm-Gg: AZFdTZctzsuPlm5drvLaeoKVbe4Reo90EdyIe5npA5P2buLO4JJofOhkuXw3qAmJzwB
	UbwKVxO5w3b9NFP8aMZ13rYP5tXYOo54f6E71QSBoqymE7f2VaRn0bA14ceykxC37T6RTned5S4
	J37eC9UElOAURftbdIUp0NKXqS+kU/4ngpgJALaEyZwyi1iwN6sCNQFTUc29U/YMTCs/Pa4icu9
	LaNed2UOEt1A2WyxSKcxW1JR8QUafQhwbNnakncwszWGHto4wVOdhitAqb4hdFBiksyCOf+u5aI
	9/GZCL55whboLDbVqi/hpSwi8QeXKtzap62mw2hDECjACjnGKhSoHNLKBd9Ya8mSk7FGQ6ecwwX
	Byl4fxgr6UgAgICDtbcuOiJXPRxheZ2/1y7g6H98OYuIoT9/Zh/PpCfk5yz5aG9M7sbPd29QISO
	DtqkB3xIo9GHsmMI2/+dq6IgsYQLoFMx0O4pHoBcNKD/Od8idPzJDP5c6VZq5Bm4q7hL7DnelT
X-Received: by 2002:a05:620a:5394:10b0:94a:ea8e:5379 with SMTP id af79cd13be357-94f12f888f0mr48129885a.81.1797477238108;
        Wed, 16 Dec 2026 19:13:58 -0800 (PST)
X-Received: by 2002:a05:620a:5394:10b0:94a:ea8e:5379 with SMTP id af79cd13be357-94f12f888f0mr48126385a.81.1797477237525;
        Wed, 16 Dec 2026 19:13:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:31 +0200
Subject: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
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
Message-Id: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7535;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IMo+MlOGnqehiNcBarm4YUUEr7Y/vJ/4VgSGrvIB3Wo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NZE1oQ7Th2LYXS9BmRDnBHbGomr+iOPIkMs
 l63UMj4YdKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTWQAKCRCLPIo+Aiko
 1Xg/CACHJYJMaqos12yy0OAEn2QrkOBSkzNZDZLTbNYti82rBdzyFzV+89Lsr5MFOannh7F1r6N
 waCfTyZQDY0aHEbBzO0A0HwQ+ZjRIx6PU0eW2m1BAtocOv10ydDh8X234sDMQHIvUNe+9iTDupc
 +oN055WQzIXa27yOwmZZKsSF7cuhbjzrM9ut1VbFSWC0iZKv2LLB78An2kdbrnfpo3Rt4uHlCGK
 yU/7MsEoEmzllBgEhBP0taV7PE5B6EyqxsT6+MrinHrAUkOItWMn10HL784U5XBoVgOClDWGGqB
 nuBGT3wUZ2d0t8yLR3y5xse6FqxqP3k7liE1t0nSAs5mveYn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: zktfF69zTUtLz361bJ6A7f5Pnyg2qGf4
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b235377 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=XiWqg0wwpxDbGcw20FsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX4v1k5Cw0d7AU
 Iai55N3MAPz+w8sLy/v6sjaP38fFBa8gCynORgK5xufGooh/f5NCulIaPTOUNJ6U4xW9/50Z9yh
 zK1rpKtY7JIED2X5IkDF4KqMAqo5ADc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX9cz6JMRgwwaL
 pzltaks13TVQc51k1LGQ+KsF7J3Vvidm8W2KJxw46PitjQFUFvrN8gn9XLr3A4wXRj+7lfu6Qrd
 C8lyKxMwz6b4JdE2osc7tntYxMopLSd3bUWrp1chFfJ2TRT7j7yYs+HOZXveyI91afeHDOrdRaX
 KeeIxwHLdL7MrMHpmlyiEFOZhMZwvnnrAb2CXfx+N5DKS4tlpQWt8X9IBI58+zbvLaQkm9O5TNa
 Sk4SORPkFlX/mlEiwKsu/xHiz/pS9DY/jQ7CCGjXdJLvwlDbqVBjvZ5Di0vjc5vtmjeEoR8XL0S
 Rtl42akq51Dz9Jix3Jb6NAm0OK9d5APRyOMUMC2uaVegzFWS7t+Zz7rZo0nPo5/em824+RvaS5a
 4pHKH2h31Vt6OxIXruRilDDfCbyhuPRBmn45FpE2Ph1fcr4Pg+69olbFx/0agyokFLntNTGtzbZ
 3ynkBeL2lxNvC46LG4g==
X-Proofpoint-ORIG-GUID: zktfF69zTUtLz361bJ6A7f5Pnyg2qGf4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

With the NoC providers described but no consumer referencing them, the
NoC bus clocks stay at their boot rates: nothing votes for DDR or
config bandwidth, so masters such as MDSS or UFS run on whatever the
bootloader left behind.

Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB and
SDHC2.

The GPU and SDHC2 drivers get their paths through the OPP core, which
ignores them unless the OPP table carries bandwidth. Add the peak
bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
OPP table with the vendor votes of its data path and the CX level the
vendor GCC requires for each rate. Like the vendor kernel, SDHC2 votes
no CPU to SDHC config path.

The data paths are voted in both RPM sets, as the masters keep running
while the CPUs sleep; the CPU paths to the configuration slaves only
while the CPUs are active.

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 90 +++++++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index 3824ebcc5fbf..aa8bf9eafad3 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/interconnect/qcom,msm8998.h>
+#include <dt-bindings/interconnect/qcom,rpm-icc.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/gpio/gpio.h>
 
@@ -1014,6 +1015,12 @@ pcie0: pcie@1c00000 {
 			ranges = <0x01000000 0x0 0x00000000 0x1b200000 0x0 0x100000>,
 				 <0x02000000 0x0 0x1b300000 0x1b300000 0x0 0xd00000>;
 
+			interconnects = <&a1noc MASTER_PCIE_0 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &snoc SLAVE_PCIE_0 RPM_ACTIVE_TAG>;
+			interconnect-names = "pcie-mem", "cpu-pcie";
+
 			#interrupt-cells = <1>;
 			interrupts = <GIC_SPI 405 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 406 IRQ_TYPE_LEVEL_HIGH>,
@@ -1093,6 +1100,12 @@ ufshc: ufshc@1da4000 {
 			compatible = "qcom,msm8998-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x01da4000 0x2500>;
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
+			interconnects = <&a1noc MASTER_UFS RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &cnoc SLAVE_UFS_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "ufs-ddr", "cpu-ufs";
+
 			phys = <&ufsphy>;
 			phy-names = "ufsphy";
 			lanes-per-direction = <2>;
@@ -1622,6 +1635,10 @@ adreno_gpu: gpu@5000000 {
 				"rbcpr",
 				"core";
 
+			interconnects = <&bimc MASTER_OXILI RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
+			interconnect-names = "gfx-mem";
+
 			interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
 			iommus = <&adreno_smmu 0>;
 			operating-points-v2 = <&gpu_opp_table>;
@@ -1633,42 +1650,49 @@ gpu_opp_table: opp-table {
 				opp-710000097 {
 					opp-hz = /bits/ 64 <710000097>;
 					opp-level = <RPM_SMD_LEVEL_TURBO>;
+					opp-peak-kBps = <14432000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-670000048 {
 					opp-hz = /bits/ 64 <670000048>;
 					opp-level = <RPM_SMD_LEVEL_NOM_PLUS>;
+					opp-peak-kBps = <14432000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-596000097 {
 					opp-hz = /bits/ 64 <596000097>;
 					opp-level = <RPM_SMD_LEVEL_NOM>;
+					opp-peak-kBps = <12440000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-515000097 {
 					opp-hz = /bits/ 64 <515000097>;
 					opp-level = <RPM_SMD_LEVEL_SVS_PLUS>;
+					opp-peak-kBps = <12440000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-414000000 {
 					opp-hz = /bits/ 64 <414000000>;
 					opp-level = <RPM_SMD_LEVEL_SVS>;
+					opp-peak-kBps = <8136000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-342000000 {
 					opp-hz = /bits/ 64 <342000000>;
 					opp-level = <RPM_SMD_LEVEL_LOW_SVS>;
+					opp-peak-kBps = <6144000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-257000000 {
 					opp-hz = /bits/ 64 <257000000>;
 					opp-level = <RPM_SMD_LEVEL_MIN_SVS>;
+					opp-peak-kBps = <3296000>;
 					opp-supported-hw = <0xff>;
 				};
 			};
@@ -2276,6 +2300,12 @@ usb3: usb@a8f8800 {
 				      "sleep",
 				      "mock_utmi";
 
+			interconnects = <&a1noc MASTER_USB3 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &cnoc SLAVE_USB3_0 RPM_ACTIVE_TAG>;
+			interconnect-names = "usb-ddr", "apps-usb";
+
 			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
 					  <&gcc GCC_USB30_MASTER_CLK>;
 			assigned-clock-rates = <19200000>, <120000000>;
@@ -2355,12 +2385,57 @@ sdhc2: mmc@c0a4900 {
 				     <GIC_SPI 221 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-names = "hc_irq", "pwr_irq";
 
+			interconnects = <&a2noc MASTER_SDCC_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
+			interconnect-names = "sdhc-ddr";
+			operating-points-v2 = <&sdhc2_opp_table>;
+			power-domains = <&rpmpd RPMPD_VDDCX>;
+
 			clock-names = "iface", "core", "xo";
 			clocks = <&gcc GCC_SDCC2_AHB_CLK>,
 				 <&gcc GCC_SDCC2_APPS_CLK>,
 				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
 			bus-width = <4>;
 			status = "disabled";
+
+			sdhc2_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_svs>;
+					opp-peak-kBps = <3200>;
+					opp-avg-kBps = <1600>;
+				};
+
+				opp-25000000 {
+					opp-hz = /bits/ 64 <25000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <160000>;
+					opp-avg-kBps = <80000>;
+				};
+
+				opp-50000000 {
+					opp-hz = /bits/ 64 <50000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <400000>;
+					opp-avg-kBps = <200000>;
+				};
+
+				opp-100000000 {
+					opp-hz = /bits/ 64 <100000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <400000>;
+					opp-avg-kBps = <200000>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_nom>;
+					opp-peak-kBps = <800000>;
+					opp-avg-kBps = <400000>;
+				};
+			};
 		};
 
 		blsp1_dma: dma-controller@c144000 {
@@ -2914,6 +2989,16 @@ mdss: display-subsystem@c900000 {
 				      "bus",
 				      "core";
 
+			interconnects = <&mnoc MASTER_MDP_P0 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&mnoc MASTER_MDP_P1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &mnoc_ahb SLAVE_DISPLAY_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "mdp0-mem",
+					     "mdp1-mem",
+					     "cpu-cfg";
+
 			power-domains = <&mmcc MDSS_GDSC>;
 			iommus = <&mmss_smmu 0>;
 
@@ -3263,6 +3348,11 @@ venus: video-codec@cc00000 {
 				 <&mmcc VIDEO_MAXI_CLK>;
 			clock-names = "core", "iface", "bus", "mbus";
 
+			interconnects = <&mnoc MASTER_VENUS RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &mnoc_ahb SLAVE_VENUS_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "video-mem", "cpu-cfg";
 			iommus = <&mmss_smmu 0x400>,
 				 <&mmss_smmu 0x401>,
 				 <&mmss_smmu 0x40a>,

-- 
2.47.3

