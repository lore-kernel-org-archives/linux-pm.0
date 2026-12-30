Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607279;
	b=no4OdQ40NwZsSpRKexlCsQaglaV8xru/28Q4FJx6WBZgREOXnESoHpZvwaObILSoGlu9
	 6LMMkF9U/A71P9hVah3RlN1NDSO0qeb+om7v26axghVQGTS/OLADZfOvAO/I84qW3Kcmz
	 XLjWyQs2HUoee6a5OH+rttsMpYviOTxDdEcusUgEJ5znxSEZ1v4uEufGj+Tq5RjU2VXRV
	 FsnQ4sGcMtBUmlBEGFGh0uOedkHJU45ctVLLKrD6SazZl4zoGlrDA/au5I8imsQX6AZ7Y
	 NHDJJC3Uy3uhKUXU/Eg14LwtQDTUPu2erkPmc7e5KXIacbkQd1RuE/tu/BHkqgl/vAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
	b=dDGHDCB+uOVW5JcUCpggccmhMBIW3qDGwhV/CCZDJ3/mXyV4Z+9JOBoJ96tJ1FgtEOZj
	 d4R82V+OcVoGwHZs19J/p/+g+ULdou5HFeANxO11ZKeWlczRSwzKeSdh7ifg3PVJZcCsP
	 96Oiv1CtJZbaX3IsJMezfP6h+u4X8QC7sjCwOn+3AhJX1uXz6wVthmtlRAaGvBz5hoBzs
	 EmF7nZxtPUFBvseIrHxOKsjm7TnVYBDrNnoWH2Ab+8+WTOg/h2MFY7lWLfLpH4i1rq5vm
	 cZ2UMZNPEb/kNSTpl2hGDdofkTXOLIWxC4hwEQ0esQ/vqXS3bDXDoWcJRmPQ/lr10zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFo6w6qB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C08A606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 05:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C08A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFo6w6qB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rNTU736531
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 05:07:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lkj2NFcI+gKJ0gOyU2HJ5/g1
	yOojTtIIwJIVovPcyu8=; b=h3sjaI1Nw2gOGmc2rME5E40g/ioFpLZnNvIf8WFH
	pN+GMAGL/z7nQKgGPobQl7VxJ0lSWOTv1RWksxjm4rs2y0fYInhyZR1M8icVQOgw
	HqiymPhiMtnnPnMNhCq/EPH90Efnfs1T3S3g6+MDt2Bl7bzh+t+b6GmxkQGbVEbk
	KXVQrpu/5gDqtk3bMyQpPkXejBSxdMxujrY1aqp0R1SuFv1Cy2c7Y44hzzvsJEAe
	SdULVN1TPGw8E/2Npu1+DgWZkFj77A4tIHVEr4np/vXLVQjQIFeQurnyjwYUIpxK
	UPNzkPmAKuTdoM/+0RL9uMvVjuw1IuWHPoumXGcIXAVLpg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr1jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 05:07:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso8452377a91.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 21:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798607278; x=1799212078; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=PFo6w6qB6mIkAkWt2nutZub7k1co92Xhk256YiqV8WAGjQhQFRZ8uKEl12KBSO3ZWb
         D30T/V9b0fUcEIM2IRvGnfUW9B5vvw19GoVenX3dhfqbWODEvNNi6N2UZbbo79dkHONq
         dLuoz48RPp7Xbw0n2wDLGg9LZFsyJo4MUCEViT8qLryl+BYQHBet5SM0haq4qSGbiXma
         fkHNlA4pdgBQf7SRStJSxAGAPlRUp7iMxQB2dGVrzOCqPRruS1+OFJ1OwK0zaneuolXt
         rvArNg+Gql0ngOtIqILqtbsLt57okd4/SjhVluKaxBCKF0wP3RWEokimOhGldsq4p123
         pqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607278; x=1799212078;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=g8PBwWVytmuR4dbJkds7z6GE+P0MdtJv3Dpb9ezVRByGUiOnQffdvWC42y8sm4VEgL
         lfaBPqpfGNvQQ297ZnE/Bvm89LI6TNpPWgH0AOpQ3lJRyRmoVL7LxW/8CSxXEJ+P300a
         R+ldtIszlAySbxP6NfCR0fDRssHzBN6E73LlGYyIQyYYcUaiJbZMu301tRlbg4UkIRUk
         zktDjLtJQRyLY1073pZLWFKuQoPYkd0PkCBOJRBOWxYxnrMCGhf+YI9z/jHEStHuu+nz
         17N09wRSpdzUCnu0ECa2iNPYhphOcnsuEJG8BzOe7z2+8SrCtCyrwSKDmILLSOSriY01
         06yw==
X-Forwarded-Encrypted: i=1; AL+hErHIZm+IF3od5A/eDf50ZjOQABi5dsWS6eWQj5b1gTi9/9wRsUeG/q7EhPIEHLe7Cb6jtYUdGiCSig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoV1/Z68G4AhJv9kTiao+FKt4TtuZQ4BcSNgTgsfaTY//l3k+C
	fVQ6N70yCmA5sn5c80nnYA5H+Zbvt+EBUCUrQiCEeDZcTECIAk/89kqzpjdVHgUDd4G+pCx//xT
	IYh4ZA8jx9lIpJHIHCuaA3Sn7Wnelnmj2UrrHxXIo2aBOpe9t6c563BTJemC/XA==
X-Gm-Gg: AZFdTZdj5ED4JU5kbTqp1JTEHXpBuf33+v8Cqkhtn6gPJGfw+bvYd2KNRYIKPpB8MSM
	PMYYEQP+IK57Cdez86ftxMflfWyyKDSTr6CNoQgB/auNdyvo3QRHMYQApiao5vbfhTnLw6TzMq/
	TD3xX5GNnDR2b6ePwQFSpUrRUgIqNb8gFjdDXmxj90QYQTp0b+GM/zVVZ4jZYujTmqqBbWScV/H
	qzwqKux2PZfv9JiUFGlnD8Nu70FEHtIuoVxPP8tfGpsqN7NlK+yMaHmO/M6vTnso8ewGq/bSrDs
	7mQw4CSzCctQpMrXvTZDP5+F0XRXE3J21euzZEfggrKLRQsrLoNrzORAzGjm5xQhnZRRLS8Etcu
	VnRD5UYWokHYk7DcX1SRY52JVDEqf7d249LZiKTxrEv99IjF19Swroq1/Ggf8JS77zh81HWb9Lj
	STIU24i0ZUIA==
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854249a91.45.1798607277893;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854227a91.45.1798607277404;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm50336573a91.15.2026.12.29.21.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:07:56 -0800 (PST)
Date: Wed, 30 Dec 2026 10:37:49 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
Message-ID: <azSRpe+DbEttSjn3@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
 <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX6pSdEw4T3Iki
 k7ryUevKVLoIQkzr5sJMSuAFwCJd+GlPvDtoBmxJB9TDJAVkPMxwDTi9I7B4BNh8giEI8ish2Vb
 aAI9p/ky7tU1BDcyLK/6mCoFt4JNusg=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3491ae cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=vWTuYemc84Dh6Lj4M_AA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 0D8oKYV7e_U-Td7XykTNvBdzWL8UCTYL
X-Proofpoint-ORIG-GUID: 0D8oKYV7e_U-Td7XykTNvBdzWL8UCTYL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfXzqqTq+D4p0f/
 S3le2U3r/UvPB0+f8wKU8MsQpxWT/rITa5jE5r+ZHcmggB8KgsRa41qI2JoZPZ95RGJFNYI+pBt
 qi+aOWHaaFuHuCb2JBlb4rndT1d3foLeDsQSh90EeOXkjct6zEE8cWSAkUgLS6/2CyQ/ENa70eT
 P7sfx/8+MV6y11C4EzFp7zM3DumkM+Yiape6Wl6ubiLgeHW7LdqdbKQ2bnQ/A3g6ZIO8yLcAtUy
 r2smPhoUYnSkSNMN9ktdCukX2DQnQSp6l05QC7XmuY4IcW+8wHD4PX4kN21MoYAZ9ioDVVkZbIx
 0pH9+Tfsiv6mCcGiegbFtKxaQ/o8RUEfIfLkLqBw7BkVcY9iQBzrGg9ja1dtx+1+sCWm4NroUA5
 GMLcH+D/jNuWxwum+SvlbTG9isW8QSOFichiBUZ2nrctjOwSirha+ySpBBmi5TU3c2JZo3XCY2b
 bagjgx6ntr5Xh0IeC5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300020

On Wed, Dec 09, 2026 at 05:30:02PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> > While both use the same SPMI bus and driver model, they differ in register
> > layout, status reporting, recharge mode and JEITA configuration. Extend
> > qcom_smbx to handle these differences so PM4125 can use the existing
> > charger driver. Select register bases and handling based on chip->type,
> > allowing SMB2 and SMBLite to share one driver and power-supply class
> > device.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> 
> This tag chain is invalid - are you missing a co-developed-by
> (signifying pair programming)?
> 
> Your (sender's) s-o-b should additionally be last in the chain
>

ACK. I will add co-developed-by and correct s-o-b order in v3.

> [...]
> 
> 
> > +/* PMIC IP types */
> > +enum smb_type {
> > +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> > +	SMBLITE,	/* PM4125 - SMBLite IP */
> 
> Avoid tabs other than for indentation, please
> 

ACK.

> [...]
> 
> > +/* ================================================================
> > + * SMBLite specific registers and base addresses
> > + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> > + * ================================================================
> > + */
> 
> Please follow the kernel coding style.
>

ACK.

> > +/* SMBLite peripheral base addresses (PM4125) */
> 
> 
> 
> > +#define SMBLITE_CHGR_BASE			0x1000
> > +#define SMBLITE_DCDC_BASE			0x1100
> > +#define SMBLITE_BATIF_BASE			0x1200
> > +#define SMBLITE_USBIN_BASE			0x1300
> > +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> > +#define SMBLITE_MISC_BASE			0x1600
> 
> Do not hardcode silicon-specific bases into the driver
>

ACK.

> [...]
> 
> > +/*
> > + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> > + * SMBLite has NO pre-charge current register at this offset.
> > + * Do NOT write pre-charge current to 0x60.
> 
> The last line is at best unnecessary
> 

ACK.

> [...]
> > +	/*
> > +	 * SMBLite vendor bring-up register writes.
> > +	 * These are undocumented initialisation values derived from the
> > +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> > +	 *
> > +	 * Float voltage is NOT written here: smb_probe() programs it from
> > +	 * the battery-info (or leaves the hardware default untouched if no
> > +	 * battery info is available), so an unconditional write here would
> > +	 * clobber that "preserve hardware setting" fallback.
> > +	 *
> > +	 * Charging is NOT enabled here either: smb_probe() enables it only
> > +	 * after the float voltage step above has run, matching the
> > +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> > +	 * chg_disable_votable).
> > +	 *
> > +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> > +	 * hardware status registers downstream -- there is nothing to
> > +	 * configure there, so they are not written.
> > +	 */
> 
> Use AI responsibly, no one is going to review this mess
>

I am sorry for the mess. It will be fixed in v3.

> [...]
> > +	if (strcmp(pmic_name, "pm4125") == 0) {
> 
> Huge "no", use match data
> 
> Please analyze whether keeping smblite in a separate driver would
> be better, there's a huge amount of diffs here
> 
> Konrad

After discussion on your comments, in v3 I will be adding separate driver
for SMBLite. Thank you for your guidance.

Thanks & Regards
Raj Aryan
