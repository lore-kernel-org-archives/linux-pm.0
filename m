Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635232;
	b=2ks+upu1u2K+47wYHnJmLyJ8V0NkxIZ41UZGK6mSXSiU7B7G9MPJSneIc6ZVaO6e5s1a
	 eRSukamgQwj7HdFXnqCKpaIwLe+JJKkad+oFFNzwlKeU7cYm+kts1FYFNZtPeu+MSXtfF
	 YVGVfHAhiZce130siGsyHmCZI3O6xtkK+ZYFaOebc+uf5MGHaVrtUot6/PnoGgSQHxN5V
	 bNS1L59Ra1F/wu+aok0Zz0WmXG5Qcrn/KyPZW5hfyKfx5x0rhNW9cRwxIQLAA2NP/3Cuy
	 cdNH2pxNBJLtaONmbXsXQJXokbHrO/Pc+hm5C7E/huRB1ohDjroPg7TGMs3E+bBbAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
	b=FgMdsV+ArMqjA615b7Dmj35enSdoSoxMdDwb5IPW3xIUTvX5FpXEJhcJvsbnMeOkcXTH
	 crQyjdynor72r4spESRFIwYFfTDAzToXu6hTUv/RKU/8MtYMj4eAVmb285yL37MRR2QO7
	 langlbNVFX/HZeZ7g18y7fpHbruFFxZzs/wDDmqN2KOPDtpIdAb9UqrVSF3f7IBxSDe2v
	 vFSgB1AdVtoIoIatpR88dEa8GrxGawpw/uOFzTxvREmhjnovCEAN04c/0X1B5RHLMS4R9
	 z1u79wMB17kiZPZTkAhhdGflTsdLDeicxAAbFoY2Xoo06FoDTLk/UYnAx/ggPbsSvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cW4Cc529;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1217F606A69D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1217F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cW4Cc529
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXEk2144151
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=; b=bk8iq1SxKTXWOviP
	0abtZSxQUC/MB2BcMkIlVPS3y+YcxLf0dpgtLAbg9Xy3oquSgt5Pg51ZG+3cUrSb
	iH+2qXkj6s3lOris8N7HFeybhYgYhSVUy5L4ovX7kBVUjvgwXMUGQ0dP/gBK4ftN
	X3FM0ZjDaYvSHWLBHVNo3k+NunWcRISlbbmVFcMd44J/TBYYAQeWDAD5cGV4h9x0
	+Ed23c5+QfsKxFyi4AL8R4MJm0MU/wB+uDNCS2EX4EkQHplBkIq33PM51MAiJ7fD
	ay2ORr663+HaV1h1GqQcVQyiUrlN6vF0rfat/3iWXAQyO/670AkZbUwx2I3lMoyr
	ksW15g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1eux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ff1ac3a60so234312285a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635228; x=1798240028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=cW4Cc529U5dwDwWiUvyAqRi6zJJf0DGMA3VCCX6gEsarG6zkYQL+BfgH1UYOBWFDAd
         s3qrtJsrWNnZdt5aM8ySXfTQF0cat24VwOyCiMqFr7dKrDkx8DcyQUeq2snWjSL/BeWD
         RZk8aCby7B727wh3hh6iAXgQVf/BlksYevH96F4vby954qCcp977vwqaQ2iW2/A8OrKR
         evfP4+qpMwJk8+lj+GsPOzj6IPyqE/fFTv8SCE43TYlCkKHkGfynsAu/YVR3x1d9GXva
         5cH4FJb+rJiIpKB800aEFuxAOqEXjxyBakKpGE1yTyWo1jSH/SeJD0dTJ0DR97rlBRl1
         uTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635228; x=1798240028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=Yf+tCSuGDM0sn5n2PPKx1swhTrrw1rKZD1ge0hM4+DH24gEoVZsHPdgSy0T9nLDrvI
         BobmLLPLkulowL+IuV5E9QOTUfbMU5F8uwLmDumVRr9ElmSlCub7VER0zjigMm9VraeO
         q+ImNvJMgCK+HGL7Q9y+jFvJg2LD45sLr+OPO8Sd7A8jgRGasBa66WZ9em1eMxAftcbD
         BgvkUCYU55TJf8TlT2Lt2q0sG8r75rbJr3eojOvls4fIyM3hmjyRacrRiZHXCTAz14bg
         uhoTqA9R+8o+zad+YjXqQ6AWlDQ7q9jsk3qBg5kY+ZDf/DQ6opfckQyiYkZm8qJyxgk3
         r+wQ==
X-Forwarded-Encrypted: i=1; AL+hErGBYLTojgRAqWuf+rZxh6ZF1LyGmMNQaeOUAJ5gywMRRvt1WZ5wyLZmsMxGeX/VCLn/YDPvinR2Ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmcnBgvq+B8/cKVHO3vVMlPf5OENRqQwJ6IPD/J7BZRlUWFPV8
	fLnsz+lIOU8/Z08dIcaI5IJuJWXf2rNOnajQbH0j1hG2aWBCbu8OGgIn8P12AogkPodbCIbnS/9
	2Yq63ewqe7zaZVRMLrwCvp6KlzkejxcUJ+NQv503cxV3chzllc/VVawJMWuDjNg==
X-Gm-Gg: AZFdTZc3lIhNcTup68CZb/BdBmLx0X1+SlVtZKMi1bktq9EO2fIFOPQ+nx2Sgw6oHRU
	KiL4Lo0dmQzoUpcI+rNYryL5tid6qqhskIjvn+BDBXa5J0FHAq3Xz90z36b0CsiaWxQwAFRao04
	tQZVZdz7CvAc2/iKubnB7XxQ/Dg8fDNhfWlqM5TfGEMEX0avbm5lV/xmobrFKitHTUHqIjMuZbb
	YdC7dKFw96Q4mEQ2r9dsPtMdEPhzn/0lVOu9NNW4RnsCIxvvoAxhQesFisd97z6ihl8NP7ESjsQ
	OvA7gNLHUkgkif7I21lMe+5OGOlgxUYMFKkR2Z7l+YxBGNZdtdNjkdWOZVsbc21UAp5fw6K46RQ
	u/RO0ukZS2KOUb2b20fDQf0T1cv/c7X0PsKC4qAEgDh6ohsZn8/mABg6YL40JgTpqXTEdkCJrVk
	NaBKhk1SBP96Z6X1gNbZsDB+KiiQqP/BmXdKQBs2k7M0mal+vhE8reYLs2M5I8LZYqzqRt+71Y
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290265885a.18.1797635228432;
        Fri, 18 Dec 2026 15:07:08 -0800 (PST)
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290255385a.18.1797635227907;
        Fri, 18 Dec 2026 15:07:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:09 +0200
Subject: [PATCH v16 25/70] pmdomain: qcom: cpr-common: read quotient
 offsets split across two cells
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
Message-Id: <20261219-cpr3-gfx-v16-25-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3340;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K78PJjFo319OU6K/YZcSi4BWGkmKbS+PBk1WFibsanU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrw+/fYQTR7cQtdTWQB7qQ74j6+Q2Jqvfx+
 wwZ98KbFk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1SrGB/4xWBaH1pX8PYjGHIBsFP2KPC3NXmWj1sy7q7AUqPJAK0ZTQ2Hah5QxoqGqrwdF17FmBsr
 M7jAgY4QARSlIR7P43E8ZC7+vqxQAdjwbETwOWGQ12ebLH0cL3pkxXs+rGBcWGnkLyqYdLVIAUj
 yXjw4iXonRWxAabetXjAUdFWQRs8hzIsJPzrxS3nsQ8D7KqabaVk3JYAlHW7aVBGye6zXKKwTBB
 6/H7csDWr+JnnTzHaCmPrSdGKgtbQ1esiuQxVvHIvi1iqC1H/IgySxxALGWiRhBikvtwimriyHh
 GULSAy+abGJ4J3wvk8h/NY+YxPtEZObcGLMxugq40o3t2mWj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc9d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=eeCay0s4678IO-sIm3IA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: TKMRoRFJBJabR6fYfTYZ_fQbzsaO2KHJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7GebqbpW1bGM
 2nWSkwDucd4uPYC+CarCjuroKCJisvtzeC883lOItQ0B01I70cmr/XKX/BdAvdPMQnLZ3RR1qbm
 hpbrcqQ42lHzSr+wurTH4y5pu2+02p9CDSlm18vu1yk7KIgOMsjWy9VVjwyoKRf9Nc41Te3PCqZ
 xLLG+PAnf1qypRIOHX+HiAe4pGwSRAnFUC73WcGcoC77PSRCS2pMD4nTWQgzVudc9NN76xGAQ5l
 EoB3HEWaE3dz+YqlcotdLobW4Td0uQhM5uHy4O5hjcM6oeUYUaTP7Ghr2vPeAFfkBDa7dPNzXQn
 zIg2sf0mInCf1djZhtwy4lZWmcHSbqQ/34aEIh8Mu21GVtRC1nv4Up5NnFKaOixZh06jis+z3gk
 7K9wuU2eKX3RvmFnlWDCPJedjV7DNe955wSMqAqEphwn2Ef4r2B7xfMPt4c+RG09uB9cV2nvydG
 IfSBpSM13HNKJ9WXxrA==
X-Proofpoint-ORIG-GUID: TKMRoRFJBJabR6fYfTYZ_fQbzsaO2KHJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0K44Ap7no60V
 9d8gJyN+j9Y09VzhVgwCLMjYrbog0fXbUeESyyqNC1wLJlF6XzP8Da5+azEkUCCpHtYukDw+4Rx
 iCA7hLHrxDfmMMzvsYophsTfCPot5yQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8998 the first quotient offset fuse of the performance cluster is
made of two bit fields of the same fuse row, bits 13-15 and 21-24, with
other fuses in between. A single nvmem cell can't describe that.

Read such offsets from a "<name>" and a "<name>_msb" cell, combined by
the number of bits the first one holds, and export the helper for
drivers that need the scaled offset itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 37 +++++++++++++++++++++++++++++++++----
 drivers/pmdomain/qcom/cpr-common.h |  4 ++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index af8d15355ece..59831c56abaf 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -279,6 +279,38 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 }
 EXPORT_SYMBOL_GPL(cpr_get_opp_hz_for_req);
 
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &val);
+	if (ret)
+		return ret;
+
+	if (fdata->quot_offset_lsb_bits) {
+		char *msb_name;
+		u32 msb;
+
+		msb_name = kasprintf(GFP_KERNEL, "%s_msb", quot_offset);
+		if (!msb_name)
+			return -ENOMEM;
+
+		ret = nvmem_cell_read_variable_le_u32(dev, msb_name, &msb);
+		kfree(msb_name);
+		if (ret)
+			return ret;
+
+		val |= msb << fdata->quot_offset_lsb_bits;
+	}
+
+	*offset = val * fdata->quot_offset_scale + fdata->quot_offset_adjust;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cpr_read_quot_offset);
+
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
@@ -294,12 +326,9 @@ int cpr_calculate_scaling(struct device *dev,
 	prev_fuse = fuse - 1;
 
 	if (quot_offset) {
-		ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &quot_diff);
+		ret = cpr_read_quot_offset(dev, quot_offset, fdata, &quot_diff);
 		if (ret)
 			return ret;
-
-		quot_diff *= fdata->quot_offset_scale;
-		quot_diff += fdata->quot_offset_adjust;
 	} else {
 		quot_diff = fuse->quot - prev_fuse->quot;
 	}
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 6919e7802483..c512ec4aacee 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -35,6 +35,8 @@ struct fuse_corner_data {
 	/* fuse quot_offset */
 	int quot_offset_scale;
 	int quot_offset_adjust;
+	/* bits of a split quot_offset fuse in its cell, the rest is in "_msb" */
+	int quot_offset_lsb_bits;
 };
 
 struct fuse_corner {
@@ -97,6 +99,8 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,

-- 
2.47.3

