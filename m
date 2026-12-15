Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362161;
	b=Su/hoSNFXA4OaQ4/qy7rxNZIoekwDGdhvly/RJh/+b0c50dZTT8EBMYD9bhTgPqZ+EMs
	 O6KMLqqciPvLM+8ZaFtVMemyabEYKVnxOAAyUOcMYM5nmn8gXAKzreVVrnzYPsbBkztH8
	 51aXQ1Yozoq4nttwocWGARfzIEwFAXbIcvT9BpfCvrAN5kogZ9Ig0YpaPSfpHRTBwpYSQ
	 iNQ4EeFJw45oy4GHxb6dJqUUy8SSPAGKD7xIHu6nDIli8S0We3eSsYqZ7P4Uqi77M1mlH
	 ErV3KUIN9ngCap4utYwBdwQ5I25LVuFKrDm2veIyrMnyQvUoOetmzmRT9u0LSas8hIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
	b=0nwCd0I1uihlt0Rls0BubPoszcs6XQVqogGpGR5K+V7ODQ1wuovqElIAmmWVsbtrLPrA
	 LgcAi7uRF0/yZgsfY0zMC7zEQhGm7BmoiG2DxwRaIJlaxIwsjOfDiFBxh1f3ur6x3Zv93
	 eXDQkITx/VyCIMQJe5kCBt3lFyr6ObUnpCIL2gsSSHq00pH4nX9QN559FwhMeDMMNVFe3
	 wz50mJxykuCxRXeESNGuw5v2qONGXBBPKVBIFLkU9StTXMGLEta+EIfPJW+eMX4tkmn0O
	 OMJ9LJ6n7wPckHlR3XhhCF33rYfbUiEKJkYqhAo7vToPk2ezWCgjuauan+ip0IozZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PukbPHxK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eyN/FLej";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192B3606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PukbPHxK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eyN/FLej
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxCv3110063
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=L067uF4u9SsODl7iDAzP/y
	/Hefb/NvwmYPsxOKxLrpM=; b=PukbPHxKnsE9nSN7doucs7MEmLMwCGVfUyUQRJ
	QsIVYzXE/Vz0T5htuKbWHtqPHJ2sF22bVrAUz7IT0JkOgis029LV4CSXNHtz0BMl
	JYDLeqvz3FpWFEWpTyEBFy1I6KP8rlk/oQtm2DwCaWTnNY9tgHsSWgQGeXfh28zG
	681D1DNYWsTtyYqj5GWkGUkUt5N71cnbJ+JqAuV1FUfJhnaVArQ5L01ZL2Icrdy+
	U8ZIbEHGXldhbxsJiZl4IfPl+b3tnk29BtVkuqYB/ZvbtuWFSBUoYg5qbW820o0T
	Sisr9JMzoubbN0fc5WkbGWjd3qM9cytn4a5o2ydz4QVi32FA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43mep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:16:00 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc06b9ca9eso127045137.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 11:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797362159; x=1797966959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
        b=eyN/FLejRA4ylqN4VGXsA3+4sFTQB/MmVs2e8PUvlzWBkO/jagV6aB1cfJGYsvnxXS
         DDOtIp0M9DuEVkOzI/LrCmf1SB4+a32G9R2v5eojA4hf4xZQkrtG3s+KDybBvsWhuCjI
         QBTI3kh+vi/0pMXHjROvNqxITaXSgf/9uDFjTl0V2NX8ppOrCyvvd3A12f2Ob7k7D8/F
         I82N+fmidYUvYelhz+rr43wOInlu6LoFwBTJC412j9oJxLUM1hPgrb8ddKt70vp/GMBS
         qNcF5q4HlOeuwuyhosNrvYvtCHgLVUwSljka8feDhzSf5Mu9Wiqv82tunRmIInTZj/ne
         jXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362159; x=1797966959;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
        b=RYmibwl2eGAuvFledBlaxtMQGz3GmL7AXMBjzB85y9NIdeo5TFu7Gzpv7OpY4yfHzz
         dbTlPmoJ8QblPgoTB+0C3VLBIj8LkQrzZoPWhipCpunce5a3dTDfn7Mutv0m+Ij3ijnK
         kHYrafY49YsJ1BHYl5uUsZoQqofLPvTcVJKbCmJ24UeZi7JhqDTbcJe3Mu3IyzKH5LHN
         FceazSlZihAZXd/jn9KrAl/EvH4Ypz54gEjvURoUAK7NdExz/Ff/ufuzH8dvfENyjxDC
         6Vu+0RLFiAHeD7fOs6dDQP76i4X8vNr4tTUIQRlZQp+8gvBE7Myiuddu9/KhSYwj6/Ct
         KABA==
X-Forwarded-Encrypted: i=1; AL+hErG1YjFN3jNKm7f6RlYL3gqhtYFad1c2rn93BxiIndTDFfs+O0LxtKP5384nSXh9FHrebfpbvs/kkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpo7MWKFwIEneDrgkgefBCAdvwq8w6fuqbQFQLcWq04+BydNEl
	7xYmRWC2ntnjTXiIbpU1wa+nyvE2Kt/tdv821u6r5g6bpCPpCq7BIP+M/ezqgqZ4YSv/wZmiLp9
	w1crpjaKrX+pcRtGcDUJOOJtGuZ7tot9j4dV3Pt1AzNJHS6Aux77hdbZSNo3D5g==
X-Gm-Gg: AZFdTZeBpb+F4xjC/S3L3rgmQB/LaSQYTQkhNR3qIv7T1nspsV3aAAojvlZPvSyoBNe
	f8JCJW0ckL7hmcF9VAmJQys3x7Cui6/ksUQVXsxUsX914FWywQD12nvhqc1Xg5XGsHsf2SuqUf5
	XZvFe+ennFd3LUkp5JB21SLf9kq6/QbsqBGmsj2mx569QWufSGg41mvK4s+7BYRenKy5TrIeQg9
	DOjWOUQiD5PljKIkK6M0GCIeSX7sbN7N8/8tQSOX6aaRYIZrjkOcxG4M8/LhJ1hxnMIBSGEyNuM
	Z0OGMKyXeSe73+Se0/EBFNsk3HTvBbAWMfmyWRr6MtpKWXJEM68Lo8/IxSvzCnR8strdD4NvBZX
	yTuyX8Q5ZZwl8V094Jm0Rjm1TmBZ/wotfnPY2U21+B0nbAwUrPFXGS3Lsri4KL7GPcjwAqlXEPu
	fpC8vOTzqKM8QvZnM6CepLCAspSNurwg==
X-Received: by 2002:a05:6102:80a7:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7dbd02c3c18mr381091137.34.1797362158891;
        Tue, 15 Dec 2026 11:15:58 -0800 (PST)
X-Received: by 2002:a05:6102:80a7:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7dbd02c3c18mr381039137.34.1797362158186;
        Tue, 15 Dec 2026 11:15:58 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm87306055e9.13.2026.12.15.11.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:15:57 -0800 (PST)
Message-ID: <8c5df025-fd25-48b4-ba6e-a5159ccaee08@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:15:56 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukasz Luba <Lukasz.Luba@arm.com>, Zhang Rui <rui.zhang@intel.com>,
        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
        Christian Loehle <christian.loehle@arm.com>,
        Christopher Hoover <ch@murgatroid.com>, Cunhao Lu <1579567540@qq.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ilia Snezhkov <iasnezhkov@gmail.com>,
        Julian Braha <julianbraha@gmail.com>,
        Julius Bairaktaris <julius@bairaktaris.de>, Lee Jones <lee@kernel.org>,
        Patrick Fischer <admin@tsv-stahl-riesa.de>,
        Pengpeng Hou <hppiscas@163.com>,
        Sreeshankar K <sreeshankar0910@gmail.com>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Svyatoslav Ryhel <clamor95@gmail.com>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
        Xianwei Zhao <xianwei.zhao@amlogic.com>,
        Yaohan Li
 <shunsheng1218@gmail.com>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Linux PM mailing list <linux-pm@vger.kernel.org>
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Subject: [GIT PULL] thermal drivers for v7.5-rc1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2191f0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=0OSd5Cmlzq_XEg6uGVYA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: M5arSPePI6-BLio5YPVszlNb2qbfDL12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX9EkzuGYlQ25e
 cIB5DWRN8DX9XIYF3xAGotXwDH5dZdw/Z79k0bucKtFQFL23lSIzuZGDv3UWrZbOls4Zk+mXgve
 N4qEAkmj7C5fSINuZQzgdFenDjQ7vzgKO8v2ik/32vi2TvVdq0PJNYyzX4fAQUICcTsbafAsDrX
 HDbjrgsZYm/Sx/MV6Jqw7m2J2LpXNZmHjn31n9se94I26cpIYqOPHIy5UT/TKgWtwOyexWk0n/u
 RlBopuHevTKPce2zSrrqDJPBHfR4OF3wIl2WTtwqyffNb38vEEYo6WNEgVLL/OtZi6lTcEMaeuR
 kisdmhF8PZnY2uWy11+s68SGPwcMMy+S5NbTTlgQ7km/wyPb4P4Zr6vGdGPYb5rTL0Z/SBus/St
 Pvshs9QF7hMDNGfhtND6VRBHdopNmxbMGE0MTsBJDaiq+NqjkbB0+vPtPSUm21ATDYns9RUOfBv
 5YZXRQL+qAc3hBwtwJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX+2h2y8SmkNzd
 t4An9lJRQXtJR9HSQ8HaxZ+cz1terZnVdwyxeUHv9V/ZLm7LfvHY0szF5z9nI3oV8BWJ+VbNG7E
 ixwaz2ic1GjwhOkCTrPw/R8ihEqBb3A=
X-Proofpoint-GUID: M5arSPePI6-BLio5YPVszlNb2qbfDL12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150076

Hi Rafael,

please consider the following changes since commit 
0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

   Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.git 
tags/thermal-v7.5-rc1

for you to fetch changes up to b5766b1c196edb117fc9b36701a93d50393beb14:

   dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible 
(2026-12-15 15:53:52 +0100)

----------------------------------------------------------------
- Add Rockchip RK3308 and RK3572 TSADC support along with the
   corresponding DT binding compatibles (Christopher Hoover, Cunhao Lu)

- Document the Qualcomm Halliday TSENS compatible in the DT bindings
   (Stanislav Aleksandrov)

- Document the Amlogic C3 CPU thermal compatible as a T7 variant in
   the DT bindings (Xianwei Zhao)

- Replace the hardcoded CPU-to-cluster node mapping in the Qualcomm
   LMh driver with per-SoC match data to support asymmetric cluster
   layouts such as the 6+2 topology on SM7250 (Sreeshankar K)

- Fix spurious CPU throttling on GS101 by programming the ACPM TMU
   hardware throttling slot from the lowest active hot trip instead of
   leaving it zeroed (Christian Loehle)

- Fix the Exynos ACPM TMU system resume error handling, disable the
   IRQ across system suspend/resume, implement the .change_mode()
   callback to keep the hardware sensor state in sync with the thermal
   core, and rely on devres for the probe error and remove teardown
   (Tudor Ambarus)

- Fix IRQ locking and error handling in the Exynos ACPM TMU threaded
   handler, return -ENODATA for disabled sensors to avoid an endless
   retry loop, and annotate the lockless sensor->enabled access
   (Tudor Ambarus)

- Add the missing REGMAP_MMIO and PM Kconfig dependencies for the
   Exynos ACPM TMU driver and use the linux-pm mailing list in its
   MAINTAINERS entry (Tudor Ambarus)

- Rename the Exynos ACPM TMU platform driver to "exynos-acpm-tmu",
   disable regmap locking for the INTPEND reads, and clean up the
   Makefile, probe error logging and runtime PM error checks
   (Tudor Ambarus)

- Release parent-bound resources on probe failure, validate the sensor
   count read from the DT, and disable the hardware on probe failure in
   the QCom TSENS driver (Daniel Lezcano)

- Do not arm QCom TSENS thresholds outside the hardware trip range to
   prevent interrupt storms when there is no trip on one side of the
   window (Julius Bairaktaris)

- Write the never programmed LVTS_CALSCALE register and fix a 32-bit
   overflow in the MT7988 temperature-to-raw conversion in the MediaTek
   LVTS driver (Ilia Snezhkov)

- Serialize the MediaTek LVTS set_trips() per controller, recompute
   the shared thresholds across sensors, mask the interrupts before
   updating the threshold registers, and skip sensors without a thermal
   zone in the IRQ handler (Ilia Snezhkov)

- Fix the Tegra114 SOC_THERM shifted_cp sign extension which broke the
   GPU and memory thermal zones (Svyatoslav Ryhel)

- Avoid the Tegra114 SOC_THERM intermediate calculation overflow, which
   capped the readable temperature range, by using a lower precision
   mode (Patrick Fischer)

- Fix the teardown ordering in the Amlogic, i.MX8MM, Renesas RZ/G2L
   and Broadcom Northstar drivers so the sensor is not disabled, clock
   gated, held in reset or unmapped before the thermal zone is
   unregistered (Arina Kharlamova)

- Use pm_runtime_resume_and_get() in the i.MX91 .change_mode()
   callback so the registers are not accessed before the device has
   resumed and the usage count is balanced on error (Lee Jones)

- Check for sensors before reading the calibration fuses in the
   Renesas R-Car Gen3 driver to prevent a NULL pointer dereference
   (Yaohan Li)

- Fix a device_node reference leak on the Airoha EN7581 probe error
   path (Xiangwu Lai)

- Select REGMAP_MMIO for the Armada, QCom TSENS and Allwinner sun8i
   drivers to fix build failures (Pengpeng Hou)

- Use signed integers for the thermal zone coefficients property in
   the DT bindings since the slope and offset can be negative
   (Daniel Lezcano)

- Remove the dead thermal-fw.c and thermal_fw.c files which were added
   by accident (Julian Braha)

----------------------------------------------------------------
Arina Kharlamova (4):
       thermal/drivers/amlogic: Disable the sensor after the zone is gone
       thermal/drivers/imx8mm: Keep the clock on until the zones are 
unregistered
       thermal/drivers/rzg2l: Release the TSU after the thermal zone is gone
       thermal/drivers/broadcom: Unmap PVTMON after the zone is gone

Christian Loehle (1):
       thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling

Christopher Hoover (2):
       dt-bindings: rockchip-thermal: Add RK3308 compatible
       thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver

Cunhao Lu (2):
       dt-bindings: thermal: rockchip: Add RK3572
       thermal/drivers/rockchip: Add RK3572 support

Daniel Lezcano (4):
       thermal/drivers/qcom/tsens: Release parent resources on probe failure
       thermal/drivers/qcom/tsens: Validate the sensor count before 
initialization
       thermal/drivers/qcom/tsens: Disable hardware on probe failure
       dt-bindings: thermal: Use signed integers for coefficients

Ilia Snezhkov (5):
       thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in 
lvts_ctrl_configure()
       thermal/drivers/mediatek/lvts: Fix 32-bit overflow in 
lvts_temp_to_raw_mt7988()
       thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per 
controller
       thermal/drivers/mediatek/lvts: Recompute shared trips and mask first
       thermal/drivers/mediatek/lvts: Skip sensors without thermal zone 
in IRQ handler

Julian Braha (1):
       thermal/drivers: Remove dead thermal_fw files

Julius Bairaktaris (1):
       thermal/drivers/qcom/tsens: Do not arm a threshold outside the 
trip range

Lee Jones (1):
       thermal/drivers/imx91: Use pm_runtime_resume_and_get() in 
imx91_tmu_change_mode()

Patrick Fischer (1):
       thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on 
Tegra114

Pengpeng Hou (3):
       thermal/drivers/sun8i: Select REGMAP_MMIO
       thermal/drivers/qcom/tsens: Select REGMAP_MMIO
       thermal/drivers/armada: Select REGMAP_MMIO

Sreeshankar K (1):
       thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings

Stanislav Aleksandrov (1):
       dt-bindings: thermal: qcom-tsens: Document the Halliday 
Temperature Sensor

Svyatoslav Ryhel (1):
       thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension

Tudor Ambarus (15):
       thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMAL
       thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL
       thermal/drivers/samsung: acpm-tmu: Fix acpm_tmu_resume() error 
handling
       thermal/drivers/samsung: acpm-tmu: Disable IRQ across system 
suspend/resume
       thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callback
       thermal/drivers/samsung: acpm-tmu: Rely on devres for probe error 
and remove teardown
       thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is 
disabled
       thermal/drivers/samsung: acpm-tmu: Annotate lockless 
sensor->enabled access
       thermal/drivers/samsung: acpm-tmu: Fix IRQ locking and error handling
       MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM 
thermal driver
       thermal/drivers/samsung: acpm-tmu: Rename platform driver to 
"exynos-acpm-tmu"
       thermal/drivers/samsung: Drop redundant composite object in Makefile
       thermal/drivers/samsung: acpm-tmu: Disable regmap locking for 
MMIO INTPEND reads
       thermal/drivers/samsung: acpm-tmu: Clean up probe error logging
       thermal/drivers/samsung: acpm-tmu: Simplify 
pm_runtime_resume_and_get() error checks

Xiangwu Lai (1):
       thermal/drivers/airoha: Fix device_node leak in 
en7581_thermal_probe()

Xianwei Zhao (1):
       dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible

Yaohan Li (1):
       thermal/drivers/rcar_gen3: Check for sensors before reading the fuses

  .../bindings/thermal/amlogic,thermal.yaml          |   4 +
  .../devicetree/bindings/thermal/qcom-tsens.yaml    |   1 +
  .../bindings/thermal/rockchip-thermal.yaml         |   3 +
  .../devicetree/bindings/thermal/thermal-zones.yaml |   2 +-
  MAINTAINERS                                        |   2 +-
  drivers/thermal/Kconfig                            |   2 +
  drivers/thermal/airoha_thermal.c                   |   4 +-
  drivers/thermal/amlogic_thermal.c                  |  25 +-
  drivers/thermal/broadcom/ns-thermal.c              |  25 +-
  drivers/thermal/imx8mm_thermal.c                   |  17 +-
  drivers/thermal/imx91_thermal.c                    |   2 +-
  drivers/thermal/mediatek/lvts_thermal.c            | 220 +++++++++------
  drivers/thermal/qcom/Kconfig                       |   1 +
  drivers/thermal/qcom/lmh.c                         |  63 ++++-
  drivers/thermal/qcom/tsens.c                       |  98 ++++++-
  drivers/thermal/renesas/rcar_gen3_thermal.c        |   9 +-
  drivers/thermal/renesas/rzg2l_thermal.c            |  35 ++-
  drivers/thermal/rockchip_thermal.c                 |  54 ++++
  drivers/thermal/samsung/Kconfig                    |   2 +
  drivers/thermal/samsung/Makefile                   |   3 +-
  drivers/thermal/samsung/acpm-tmu.c                 | 308 
+++++++++++----------
  drivers/thermal/tegra/soctherm-fuse.c              |  17 +-
  drivers/thermal/tegra/soctherm.c                   |  21 +-
  drivers/thermal/tegra/soctherm.h                   |   6 +
  drivers/thermal/tegra/tegra114-soctherm.c          |   4 +-
  drivers/thermal/thermal-fw.c                       |  12 -
  drivers/thermal/thermal_fw.c                       |  97 -------
  27 files changed, 596 insertions(+), 441 deletions(-)
  delete mode 100644 drivers/thermal/thermal-fw.c
  delete mode 100644 drivers/thermal/thermal_fw.c
