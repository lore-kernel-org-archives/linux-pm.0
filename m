Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709884;
	b=4T6S0HT5d6/RLSX7hwYBqQ7ObtDj8sD+VhIsCpRYV3S5pWwYmcSuHiZp2Q9bA+hrHWv3
	 w5ZgYVcz4ExotqP/Xw8FGuu6iIaJAaKCxrwNu58ud1bg+y45PGmilPssd4DMQXzS9oXv7
	 Q23Cp0u+3cVwhAMrK5uRT1WizEqm6d2iWzoLuhORuBtceZ4Xvuxx94HtwLaqVvjAD4b1m
	 upxoQaBx6DF2Xq2Xb2TKDV7ScuHqTUglGZaK9/cjMwl/oQLAhzPFtReQ1XiEUWCOG9pGW
	 e+vs+0h708faj2+23PCXXXadPyxmSlDIJ/74pw5FN+wCmm8BgZiesukLrbCP+OYKk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sq8Ev7xL6kBbSYG0pgEX/F5CUKIjsasYyptTH3+2kHA=;
	b=EndWpvGz7OCYmGp6BovzCGZGUYwHSeYYbwXt2c6HtGNK74M96oV4/wsnnLPBpr8tBfN0
	 q3XCCKKysbp5b4p0/83Fp9tev9zFzJI6EMPoLAtm8vP21AH/ZsZIMSZUk4MhHfg05bN8S
	 6hky7jiP3WJ3eoB4hnFXUGEZR/Qfg2+qsuFXMI6PCHppBHQQVmo68brnpLELxeg3VdaYz
	 4T9tZJ7yfHtYhf5UBd+ddhuZxp6MUwFhFOhZMklkPQutoR2Pmgd/UwTOlAB+IKHrYf8K8
	 RDNGoDb9NAucbRXpmNmaB9FzRKVEeIehjvMOxOITs3XXMJlYN0COjjUrkheMpNAN7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lPNeO/8J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="htFb//qF";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6098606A68E
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6098606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPNeO/8J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=htFb//qF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VLjd2609552
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Sq8Ev7xL6kBbSYG0pgEX/F
	5CUKIjsasYyptTH3+2kHA=; b=lPNeO/8J0rE7OSJpTMGC1gj4ICarUze4RrOPY4
	80Bmh3goOxeje3gWJpU6duzhgm7JtyaF4HjXALRskndNsjD7ZfX8DzXD8FvjDEj2
	/aq28fAvzir/xlF/CaAW5LPEQYo9gFz5g/c+tU8QK73UvjvhbLVEslSgII5rHb/4
	cXa3lzxCXauXh2cMFulqBAG4Sw0CkP81onIlBoIJv9G16Kfu9GJwVXRfhb/PaX/P
	YWBubDd4tZyMMM1ryki5HBV5/AJ91hS5fRfAFshFJPR0P9hUOaRa7ef2Jx7Dl+E3
	wSR7RVdk1JFYbMymeTI943l/df6w2rr2auDH9QmGAhEVEK8Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqs2rn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso6301805a91.1
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709882; x=1799314682; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sq8Ev7xL6kBbSYG0pgEX/F5CUKIjsasYyptTH3+2kHA=;
        b=htFb//qFv1WZjXeskAVkuAq3ld36+iT3mhtPep29X4PXwkB3M9MBtQMObuKm7TvA2s
         HWVfxBrUc761jlG715wxxnrmRNV4L+Zm70XhF0YHyzVekAh11NlYKf5PyIivxWHgIA1U
         dNFy6gb56ptseaZxDOuaVm/sOaPVdeaapKVSQmzysVdqO4FhRgJoCKWaMpo3/N3+eG4Y
         /ur+zF3JyzZeqSdgtdzm0k0ffp0eGN819YWmsIfZPUi7g6KHuLmiROp0XBjhskfYaXOe
         9H2EG9j1293IpSLiY46Lps3mIH/Km87TF+2a9bmHguVvGPsF0bFPuRxMZJua2hgnHrY8
         P/Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709882; x=1799314682;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sq8Ev7xL6kBbSYG0pgEX/F5CUKIjsasYyptTH3+2kHA=;
        b=zJYnmYA6T+2cdMDW90F2QbeR1Y3EsJrpKmw20XfLo2lLlF2ABMSx6Nbq/oWA5wPizU
         YDvtA2KbQcZBHHZiOot4LtiyzUyhDsZQ9fAsazSMaOmRz5Gc2dpXjYcrFRaSl2X5Mr3B
         5E2M21CoQdFwks/4tivLukintcbIxe1yTrIkiGqs5635dv7idnAXk+j+tUdy5uN0REk1
         5bAb46U56MkQ6OPTfzVZ1lWTsFQuHZ2Pqim1iype5jTqeF1ovtH1CBIYwO1F8vMAI5Tb
         oUrkBbML3hT2rV/tLUfu0x5w79cvc8llJtniCNh5GhnfTbLjFn6wdSwg8WTQjQC6Ja5d
         Ij/g==
X-Forwarded-Encrypted: i=1; AL+hErHcuEzoRnLggncKHK/Jg/aCmaKv0r7Ag1tZkF5LV/LeqkWU2N4UknbKimCmVSEu1cWCOy5pGiGuiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8q/AaNkLJvK3e7XoNgubbFzD4QPfOgyHWpHqSaVNXswzN+Oj7
	SxjmJjQjbbL2Gw4D9uQcXtXWlmSJQdLqSOjIySc3HEuLPrjxJjVOhuEX89d7XvCiEUyk8QH9yzF
	VwSHb3+WwLMVvN8kSbKhKA0DA07jT/dfwZ6ooQJ/9hCfn9tBCdCTq/V/8dFg84A==
X-Gm-Gg: AZFdTZcuz9ea/rwNyB9C7C0VI4IZXVhR++6nkBOmZYzrcvKEqCkB3LFiMbewROAaexA
	oNaR5IlVFEp4BLZRDprn12243EhzJ3pxFtA8uqPB45wCXi8wFcdPqxoVloHEqjfFT0V1l+ODZoX
	+zD4wxEkt3fykZG3cMRWnqSEH01Itq10BWuI9QyiiNiXQJwdtOslemj2XpEq+YlYovNgsJI7Yw/
	HR5oyyzMOq5glCSzLqUYSX5koCkUZxCAlVuuFiBUxiv+6FrJoSaNh9aRyLlOUdq6qClTZEPoYC7
	Q0pFWGpGaubP+FVfiBKWWYsXGb7VO3a1u5G53l97qC3IayqPGZokhKJ+4oe0sJtiWeck6ycZekb
	owJX8L8pHYy4LTI3OPry5XxCmoo4H94Ohp8eLluj3yVY1zZhTxpX5t4dfb2Qng8XzEI4CL/QHcT
	M42gs=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr23618054a91.55.1798709882068;
        Thu, 31 Dec 2026 01:38:02 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr23618026a91.55.1798709881539;
        Thu, 31 Dec 2026 01:38:01 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:01 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH v3 00/10] Add support for QCOM SPMI PMIC5 Gen4 ADC
Date: Thu, 31 Dec 2026 15:07:30 +0530
Message-Id: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFoiNmsC/22O2w6CMBBEf8X02ZK2QBGf/A9jSGkXqJFbC42G8
 O8WvCXqyyazmTkzE7JgNFi030zIgNNWt40X4XaDZCWaErBWXiNGGCdJSHBXaxlnJTRRJpTERRi
 qJOZ5LmKJfKgzUOjrCjyeHtqO+RnksFCeDgP96JuGj63SdmjNbZ3h6PJ9NdLvRkcxwamM0pwBC
 F6kh9baoB/FRbZ1HfiDFqJjbwql7Ge3YwslUgRoofguSv5Q5nm+A3IAKbMgAQAA
X-Change-ID: 20260730-pmic5_gen4_adc-f33d756bba5c
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=5333;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=+1o/V7sfaGES6yBLqExu1VogGUPB+ipud0e4UaTK/bI=;
 b=zrcBVpPruLeXSFTWLiJtCETqyPdYLq8l6c4zztCv4Ha2vKB2EWMq+NvUuOqNkG9bCWvu/30PG
 z5XtIe1kIN5Dd0S3v/mHO2p5owNKsmPOmlr2dX8lgTr1XQXmWUxMyk6
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: wh3PKjXmhb2IJLA6MtBCLNyao_SO6VSP
X-Proofpoint-ORIG-GUID: wh3PKjXmhb2IJLA6MtBCLNyao_SO6VSP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+IrFbxr8+L68
 YFzizgvtFOB6vioWa/fox9ze1Y3xsN47hLHSr7D9fC8c6qujJMRCFTw/4F40inJ19vUnSi2U4x4
 Vp3zpORcl4aW0JjqurBWYY1P036cIz0=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b36227a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=wqDyO2HRtVuthz5HTF8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX4IJnFiVG+3Fx
 240tt5hNzjJwVy6uY0OZQz5A5dSJ+PCmfdorVZkesjEzehJL3WHav0tAHHq3PW5EoE6G4I9jBRR
 j1COJ9l0xut2EnCR9WzhVeMDGzw5XD+LtnLuk8Hx94BPbDPOb/uMq1Jwl0xmIFxWlOvC7zUtaAi
 CWCFBLGaBPSKBu6GxBNvv465CGg5ayhkgCwgq96cyWniHoNuNQ3oWHRQGXveE1ljgPEya7IPHrW
 yhlJyFnF2MPHLtfUpMfaBPa9EQZfVuURfZo3mHF51vMFiN89EFglIeD/JbNuVEYE9ybhwQP2prb
 TDJM7ohSVYVwTJPE7fAKiisnVv0WxSn10UaPEAGHxJeSeE84Fwhqt55IuIGM73p4p2HWH973mX5
 LwhfL6NWrHbuZWdNpOoFVXgH1i4SSqnQdWh+SmATHfqLc/Uk0fcAxF7wa0vI30piO2aD4ZJtIWZ
 yD0rmVHbLbNwrloehCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

PMIC5 Gen4 ADC is the next generation following PMIC5 Gen3 ADC, with
several hardware changes for improved performance. In software
implementation, it is mostly similar to Gen3 ADC with the following
key differences:

- Increased ratiometric conversion resolution from 14 bits to 16 bits.
- Extended SID field from 4 to 5 bits and addition of a 2-bit bus index
  field in the SID register, to support communication with up to 32 PMICs
  per bus across up to 4 buses under the latest PMIC arbiter (v8).

This series adds support for the PMIC5 Gen4 ADC:

Patches 1, 6 and 7 add the dt-bindings, IIO ADC driver, and thermal ADC-TM
driver support respectively within the existing files, to support
Gen4 ADC channels under existing master PMICs with Gen3 ADC peripheral.

Patch 2 is a fix to explicitly assign any enum values used in hardware
to avoid issues later from enum modifications in the middle.

Patches 3 and 4 are refactoring changes to add a new parameter in adc5_data
and update some existing functions to use that parameter to distinguish
between Gen3/Gen4 ADC, to avoid code duplication by adding new
Gen4-specific functions.

Patch 5 is a minor prerequisite change to move the adc5_gen3_data_pmic
struct.

Patch 8 is a cleanup to remove Gen3 virtual channel macros after they
have been updated in both the IIO ADC and thermal ADC-TM drivers.

Patches 9 and 10 add the dt-bindings and IIO ADC driver support for
having a master PMIC with Gen4 ADC (with channels under it being Gen4 by
default).

DT patches have been dropped from this series, they will be sent in a
separate series.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
Changes in v3:
- Made following changes to address Jonathan's comments:
  - Updated wording in descriptions of new per-channel properties and reduced
    line length, in the Gen3 ADC documentation file.
  - Added .full_scale_code_raw and .default_decimation fields in adc5_data
    structs and used them in Gen3 drivers to distinguish Gen3/Gen4 ADCs.
  - Added helper function adc_code_to_resistance() which uses full_scale_code_raw,
    in qcom_vadc7_scale_hw_calib_therm(), to enable reusing it for Gen4 ADC.
  - Added full scale raw code parameter to qcom_adc_tm5_gen2_temp_res_scale(),
    to reuse it for Gen4 ADC.
  - Removed qcom_adc5_gen4_scale_hw_calib_therm() and qcom_adc_tm5_gen4_temp_res_scale(),
    as they are not needed due to the above two changes.
  - Removed the adc_generation enum and its variable in adc5_channel_common_prop.
- Made following changes to address Andy's comments:
  - Added a separate prerequisite patch to move adc5_gen3_data_pmic struct.
  - Fixed formatting in comments.
- Added ADC5_GEN4_USB_SNS_DIV20 and ADC5_GEN4_VIN_DIV20_MUX channels in adc5_gen4_chans_pmic.
- Link to v2: https://patch.msgid.link/20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com

Changes in v2:
- Made following changes to address comments from Jonathan:
  - Split documentation and IIO driver patches to first add support for Gen4
    ADC channels under master PMICs with Gen3 ADC peripheral, and then
    remaining Gen4 support, for master PMICs with Gen4 ADC peripheral.
  - Reversed order of if() checks in adc5_gen3_read_voltage_data.
  - Avoided moving adc5_match_table.
  - Made formatting fixes in adc5_gen4_chans_pmic and other places to
    keep code on a single line.
- Added patch to explicitly assign enums used in HW as Andy suggested.
- Added a cleanup patch to remove replaced ADC Gen3 virtual channel macros.
- Added kernel-doc comments for new members added to struct
  adc5_channel_common_prop.
- Link to v1: https://patch.msgid.link/20260731-pmic5_gen4_adc-v1-0-9c49b2eea6f9@oss.qualcomm.com

---
Jishnu Prakash (10):
      dt-bindings: iio: adc: Add "qcom,adc5-gen4" property for ADC channels
      iio: adc: qcom-adc5-gen3: Explicitly assign enum values used in hardware
      iio: adc: qcom-vadc-common: refactor code to limit code duplication
      iio: adc: qcom-vadc-common: add a parameter to qcom_adc_tm5_gen2_temp_res_scale()
      iio: adc: qcom-spmi-adc5-gen3: Move adc5_gen3_data_pmic definition
      iio: adc: qcom-spmi-adc5-gen3: Add support for QCOM PMIC5 Gen4 ADC
      thermal: qcom: qcom-spmi-adc-tm5-gen3: Add support for QCOM PMIC5 Gen4 ADC
      iio: adc: qcom-spmi-adc5-gen3: Remove Gen3 virtual channel macros
      dt-bindings: iio: adc: Add support for QCOM PMIC5 Gen4 ADC
      iio: adc: qcom-spmi-adc5-gen3: Add support for Gen4 ADC master PMICs

 .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      |  48 +++++++-
 drivers/iio/adc/qcom-spmi-adc5-gen3.c              | 132 +++++++++++++++------
 drivers/iio/adc/qcom-spmi-adc5.c                   |   6 +
 drivers/iio/adc/qcom-vadc-common.c                 |  23 ++--
 drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c      |  14 ++-
 drivers/thermal/qcom/qcom-spmi-adc-tm5.c           |   4 +-
 include/linux/iio/adc/qcom-adc5-gen3-common.h      |  52 ++++++--
 include/linux/iio/adc/qcom-vadc-common.h           |   4 +-
 8 files changed, 218 insertions(+), 65 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20260730-pmic5_gen4_adc-f33d756bba5c

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

