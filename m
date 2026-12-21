Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847348;
	b=FAXlTDo+D8Cs+EXEED/2MEH1sSlpLCAqKhXZd6tMLavN9ozPliC8uEgEGA4prR3nNPdN
	 0YtQeKGIbDph5h6I5MagPJu8zzv4OKlgUJAxq4SQsD6zhuHBMJq3xnG9ONZFld/+gFb3T
	 +apcwaUPg7GAcCczVv5+mBRHX0S6vOUpSLTlQ/Ic/rE0ezWUBjyx9mITtSVKR2dFD195j
	 +10Hjt1yGX21xHjCabZGYF6MxJr/SLIAQBZg9biONNmY4oFxp4aAwDFiW3BATn7wdp3yI
	 TDmDEuH1eivOf2KSw7SKDwFnuiyHeOHHiSHut2sUZLUztn/HbGJLowEteBMklFshhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
	b=qtonGkCRIxtcpllV0yCHZ8O+/C69ICGJp/YhKwHnhAjAIf9O6ML5n//+zRY4JyZ4nr/M
	 zG3wOgRZxiqxWAcNiOxYSkMWmXdFVgDQv0VRxR930cJ70XwmcmnqK9PP0jXpHt0IGUjJt
	 I0Wr07YhX7eMrpivwQRuqgQ9v4GlKqzGODB8bhaUzstRPcTelTA14RgX+wRTK6ocOTEp+
	 eJTHPcz58am87qB5qYmFr6oehxy6gHtr5cv7vJZOu8ZnsoXfGGvOYt6ao8994K0r2/KL3
	 EQoZVvg+bJCVdzNocgNkFqHza60UH/vK/P3o6K5bZOM8yuYk7MslCdYpDonOF6PqS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D754606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D754606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhow2695734
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0CNGDPWbCF8
	fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=; b=aZDUVgZnHLi6xdZtyzoROpyxJRh
	aeHeGt6zo0rXWPrYUEbJCtAc6+QhNisxLTmrpS7onfzgyQF1W1gbs/NQs7rsmNY3
	IAqbud/SjjUZI0yDLIwBUyQFqRf3jVOInVoKGvuCpX7tLwBORGXxdu94ECcCzlGD
	iwP5KlpJ4UDf4aNX7N0ghsJtDcKmCX5xpc2F5mclZE3mmpfgvBqIlTx50wq7iFNS
	fcBmuuKPUaGp2kdJgF3/8txrMd4+VPLDsAV13Gij4AlINoPbax9+3r3ujfPKmi/m
	FPdpKpO0ZmCyphJPzA/L6uBcQPoF3aiRW0+jkmNBzKzeHZyYoe77mK55yKg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrq3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab6633733so142047eec.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 02:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847346; x=1798452146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Dy84vHeHUFrmkqBAPIK3loulcUBaO1e42cg9EO3T8ILRQaLhiR95VXIYL58BXjbnSV
         Vojlx/ax5QmW7Y3C18B5PFt28Iad5cVWYotFLnXjMoNRS33+bvyLTmEzN87woGO65NpD
         nbJYk16BiDk8FJKJZG7oUZPInoB1CToka9jp8Q+cH7bSa8EyHXtq64xDDQTN7DJL/cGN
         UB2y4Xa+8O40M0e4YMQxu3aUtzz8GB8jjZOBF1uUmpyeoB9zJpfuUCnpdNkdHJpKXAKo
         v2xGgeEIbvgWPftyjPywYzLUU0bRV2gAeQzGSAXbUeWTHSeJk01o8juESEbBAVjEBo4V
         SHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847346; x=1798452146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=vtYpFX6F67gVj8uzo9e+OroNyDuh6uarbPqrqsoFl8lT8fxnqA8WSCZZ3IrQ39FMZV
         XeJbcJRj4GKINuvYBInN501pY/qI8sdRtFkx2E8ix+dzzKmXIkzk44AgYaEHZQFJ4aMl
         B7Tl7zf4IFllCaptk4J+NKgWaypHTNiHkmmsYb9H+aqCcIj02uDotitqOXX8cVb8jjjq
         O1oXW0xj8OFmuKVK9YbJBaX/RlWx7MtCeZg/3FDZIAteZX3scobiKet+Cpe7JR+jVFvX
         6G7qVc4dQ5WgIYHMbS1+rvUgu4OYxN75ajQxEagZHO6MZ+7+MJlXswNI2eHSSidh/Bd2
         cNQg==
X-Forwarded-Encrypted: i=1; AL+hErFwwMH5s2dqJNPM0Fq2gBJNY8BfDBbC0p3tCmfxNaITLuuS6h4bBKChc1UN+PQIyTT4hbRq+fCtFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEx6F2lru1NrdxJQPibQKGvyIhUysYVRmVgt54c51Cp70dWfCB
	KksohNJ7HLp1qA5YFBUCGBYN7Zc1TEmP5Bxg5rNDsacVjAGk+w8QULsH7IGeAhFSehxUmUH56Jz
	k6YwOcuvniu9lMUA/Lvkpy1MjqYRQSPVpxJGDqqfAOI3NuFppprdt/h1ljqWBGA==
X-Gm-Gg: AZFdTZe7yjpHbbJpDxAwNrqsoXXlKGlAzQAWRUUcmGktBsmY0rCAsVupyIteyBL2B8d
	hKdC1PpP5ehed6ohFSF3wN5/FpJKuV3KHYkY7zIi3bZMhAGnfcxumLTzTh8J/5Sx84WS/+o42Og
	XnIqYwi0SXI2vKpd/FR5TvOzN1Bj7AqDVampE8MU6KX7gMPgvUmcomad5FFYphw0c6k9Vo/Qgc+
	j+xIscO80zZJbZoMLRTuVi85X9PaK2DC+lljKR/TKMks8MuH69Y6XN5qYcLs3329bglvaLS1Uj3
	P9yncPZFVxM/h9ZJC5KrZFK4dGkIQIKPXucCTPMOAZdyMDL4QXh3MBo21tRo9baYcqavC5pX9nS
	w9UZkWhDLkSR+Hbf070pG+i9RlAFAuKtUqeinYV+ckYUfO10cGrvJzP8J1lg+X0mWa3PPTL5yZh
	A5Shc9CIg=
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089940c88.2.1797847346064;
        Mon, 21 Dec 2026 02:02:26 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089866c88.2.1797847345333;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm22411882c88.13.2026.12.21.02.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:02:24 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        krishna.chundru@oss.qualcomm.com, rahul.samana@oss.qualcomm.com,
        yepuri.siddu@oss.qualcomm.com, vivek.sahu@oss.qualcomm.com,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
Date: Mon, 21 Dec 2026 15:32:18 +0530
Message-Id: <20261221100218.2834257-1-wei.deng@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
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
X-Proofpoint-GUID: wTnewdN77cNB9hhjbhN7r3ro13yFanBo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX6yOXqBpGGs0Z
 tB4MCJI/1/2KmHSA59GbNbTD+qXri2299qf1KWXo/cDSwKx6F3ClDMyHVlDCvbG2KzzangCIq4n
 YzSX1ESxgU8GNmSieytPhG+N30vGGyw=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f933 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9S7KtYqORQ4VMwPDD0IA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: wTnewdN77cNB9hhjbhN7r3ro13yFanBo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0f1bCRvJ7QNV
 oNQaUvIzM2DXd6ZeWPGC8cAlRuOFWIvjNvWMxy1X4UQ8wYx5b6Rj1IVIkOVV91rX4mcJ00zwI+X
 cZ2wyjTGkXqEYtX/KLXzYlCg8UMLvnr1PV8ADxqFKUXhkFO0Wxv3re0dPC1t9ma8bP8txjth1QT
 mRkucYggMFiuf4G968Ay6bMWni0RNfQedZ6bM9fWf9ViOH4qZg5hq8B1JXRtCh3F5VkB1JCcviu
 gSpygkaeKo/Z/LcDqoi1CLpy/0dwJdnsbcjl/Ys1BnNtGhi+xeIqfFZySIl4ZMHL2bgSiixOKpK
 uaf+MHq6+9mSUurfZ4hE/AHtkD+lvJVuHr8hf3p/jffzbEqJKpnnCLYxIaHDqaP03kffGk7MH58
 xFRAtz0m8oL/CuzbNVsym9k9lYw70AFIRE35qBsOWnKU87L3/LkYoVHxuqKqdmgjwkyR5Ar0YJU
 zEFTFseqeNVhlkPEljw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

Hi Bartosz,

On Wed, Dec 09, 2026 at 05:31:02PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> > The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> > UART. Like the other M.2 modules handled by the power sequencing driver, it
> > is not described in firmware and is discovered at runtime over PCIe.
> > 
> > This series adds QCC2072 on top of Manivannan's rework that instantiates
> > the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> > devicetree node at runtime [1]. Since no devicetree node is involved any
> > more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> > plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> > it in the hci_qca auxiliary driver.
> > 
> 
> Sashiko failed to apply this. Does the series have any dependencies?
> 
> Bart

Yes, it depends on Manivannan's auxiliary bus rework, which is not
merged yet. Patch 2 modifies the PCI ID table in pwrseq-pcie-m2.c and
patch 3 modifies the auxiliary ID table in hci_qca.c, both of which are
introduced by that series, so the series does not apply on top of
bluetooth-next/master by itself.

Also, the cover letter references v2 of Manivannan's series, which has
since been superseded by v3:

https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com

I will rebase on top of v3 and resend, and make the dependency explicit
in the cover letter this time.

-- 
Best Regards,
Wei Deng
