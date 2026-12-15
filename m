Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348311;
	b=ZdJ8pgHWpS0zrSlVm66/fjLcox5IH2k92MdDxXcryaqnYZu703Uyp1BywcRt7fDmaJjt
	 /tJxUnQEbSuY8ksmPUCtkidCW5ThNsT2HVKCMH4DCzDgPCxFkVcrzUw+PG+XgHMEyo0RQ
	 qFos7MbsP4UMeuLq/QMy2fdoorMHUv4zhtcl5s7QCCo4WXSh9lxKfrOmSPTUh6J6gksAL
	 5NzLTsYtwX+IimEGIMk9RMJnVtIa1opC3DtJg0bYA6B2RFi+YXFWl6t2PkyPaxiqdprJJ
	 fTM81YOEz3sNGuicmPtIUKr7BVfTd+lBDD/yUzbm1Aa/6Dzh+xk6jSSSyHNrkDVW7xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
	b=dgsTUBYaILbckL/8/21qSAqdWFqzO+J6EEE5g7own9sgww1SdXjhIM3cD73iw9kceKGF
	 K1rDN0gVHV4mLvFnPOCTiUL2Un6dig9deU/HXSYEfJ5tkvWwm2/+eHpxxGQ79TegDj8GB
	 /afMcCUBhYr7mqIo9wyFp6I5IR8U3228bSMNEKHKVQNF7DrPmiW26E1YoT6Bo+vQUUE0y
	 7CFN1so/bp/C2M1TOG98Exm9EDrEMrhFlexko9QVEdm7UaOUffsfwq3aJ9up2NjkPeZ5a
	 5f/P8LgzsVnT2e+E/vBbQVaaYzfHVHxxeWxhlILnfQtYpRFNAzVy+WrzPQgHUnDyAQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4005B606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4005B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1GhE1238507
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=; b=GmnlS2TrCLFpWyfI
	nbM1trbUbKHlconZmttqy1GG3IfBDCpm5BFRnf5PCwUI0jVhd1EZSiAP5eiv3/+M
	aFh4MjQ4vmK0NLFzux6gOk+IkH35j8K0eJmPBTCFG8oXBPtQUtpeon4ixGDs0o6F
	xvIjtY9zZwIP+lOh3LK7BNLBQafUUoSKgOQq055+ycwb2f4M8B4pvgl2c+IThXsf
	e0UDSqVvHX1ipN6VsNxMQ9jZ3yFsayYr+YluROc8Yv4gExhXBGaK4Gzyb2w9A5qB
	FayTSMOg3gNVW+Fbb8xzKrAFZs0gRj3Ek/8rcCH1A1LJkWdqyu7IWP8tey3949ro
	Zlq2KQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjm9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso10120275ad.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797348309; cv=none;
        d=google.com; s=arc-20260327;
        b=WPyMqal5DdP0XuZ7lBZ24ld4Mn4cT77ad5nP9P95Yg0VasZweSdKLnhxiNISdiGRjG
         Vm/1zHRPR5TFx5879WO8wJvKkqCph8c4rnzZI0s7KnonvRZRm/LakAFzi1K8IoRWL1k/
         OwnyzSoIv8a7Tsd3op9xsAyO2Mo/xSZf8uhCWuExT9zjlYE8pguOygVxCqOezTpjsJRN
         2Ot9px3nTllatLNJlCc/Tv3CoiQr6+uc0qobCtGYI/KzBQeDrycAfiwahuvluV9aK72u
         9zSTMQsmNQQ2gn101T5MaI6MmPOdrky03qH31oSVolGFBCxSz48qzk59tifOYnYVI5xf
         9AIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        fh=eKNjjYvTEzR8ueMxhCMNPF3dqR/YUu/Ej7EZyHDll/Y=;
        b=HvEylAO0Nh/JE+C+vrAkO3DrUG+5hxP6bHCw0oyb+qpDEaMDBIWLX2w8Bl1R7LJdWQ
         WQIXIOT3IMLX+nooyRqZG2reZvyrQpee1c/1W9EAW1wnuB/JlShGHInTJdG7vjMVGoLK
         8iEujxnI+lHNwiGnQm0haxuXdproHJUqkwxFbP/Not00xO7fjUMp22l7qrPREWoC3bPA
         MxcQPa5aSPS4THNznD6A6Cf/jT9R9FFb58SUykWo/vKzwA8nTsUPFiZ2DA3EPRBZbKN5
         JrzAVIxzRrcbBIB42c9Zs+C7JgJ08Dw2Ks0SoqdagNBJnsc1d2Kvan+RAc/olrj9+zuy
         12Dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348309; x=1797953109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=cD9dk7ltzlbU99wB49u8PCN0H9OvuQOqhbUcbM4CpJ9O69JmepV0lfbwgAFcKUdO4y
         p+tPC2l3i1W81L96jXEyWLdBktJaqxDqWH3ZdaYNXZR1E/Ryu9KeYqhI6lICM+f+a0Wg
         MrSfue44prhcf6DqHm+S+U+0+Yw0Nc9Ns9SGeM7n1jJyzPDO/zbgOBOet45OH9muRCMh
         aMx2576ttyyTMJDBUKMv0nqS77V1XOsuLS2vyme5QaJ1/WPp6JFnEI2QRueW+/a8QZXW
         ljVHa2ZTUVWzTXm7Tq3dhzXiUd9FWI5kUdjMuEdGno9XBwAZcuhfTThXVBrCjksCBdwE
         NVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348309; x=1797953109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=cu+/qQXrsumBsccf1+i0qoJXkeQHpKfX+CX2Wf2WKWEEmCD7euag25XkdVZ/Vt+TQV
         GcV1K1OpLncs1Nv0/1V/E47FwAryR6JEgYK1izL39r8eBaAsX4USUxilJ/pjjZK+bmAU
         WCjOxHsCWX9z79mGefCscC3i3aMDtJQLzlotm55Z1/SMGV4qxCdFbvqOMot2kyP5yR0A
         ehlqR4Q0tyPSXrszRSiHxh8+8rKQmr0oXKT4lgYdktpW8JuRPYSX2SZrTDs5VIIPQHNJ
         AyUNtudvfVHlpW801R90IEV35ZEG6Q5y9Mn/0fc2XMyOXzbN0jJsESudzupY/hgHwVKc
         n9SA==
X-Forwarded-Encrypted: i=1; AL+hErFdXJBUpyxG6WLICdCCqy8St27td4gdtU2+j4f0jgYmlQMmROQREHJMHR4kjA4C2I59CbzfWe/vNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvFyr1G3Z6ekTYVXwxlKG1udEIzjikS7DMVGLh91eGbAk6MLtu
	GmTGZ7y6FHTFNACbWpt2hgVpNHLutGmVRF6iqxZ6B80QpkBReIJlx4O6VF0tahyCKe44FGsQamX
	aAZKhQyxFoFaiOCBwfRs5pUasz6L9ynX4Zk3JJonBJvu9vQNoJ24HIKYQWcLua/sBnImrIYRQC0
	GmF7DHmuxtHubxrk5zauTkP9KCgsiO8SVe339d
X-Gm-Gg: AZFdTZeueGaQX+YNFBLr/0v78w6hxf1liKO1uTmnUI2XusubjgaB7EHo9h/iqJoo7b4
	L95NtwAHtmkUXp0N2/reiEfjOYm8cfzZXQD1PCzzZ18Dee9uksbAw5GB1RhxlEf/5KK03PBS3Ik
	StaLcx04y0gWD0HPSzT+qvUMmFMGxuqGj0ioG4I2JYXAG8o9cH8qh5XdjvRXASyJ7y7duA
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f504802db1mr29497755ad.31.1797348309077;
        Tue, 15 Dec 2026 07:25:09 -0800 (PST)
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id
 d9443c01a7336-2f504802db1mr29497135ad.31.1797348308404; Tue, 15 Dec 2026
 07:25:08 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
In-Reply-To: <ax-ygsVKYVAGFGU-@pengutronix.de>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:24:57 +0100
X-Gm-Features: Aa3M54qevu8uVUMgiVpYRuZrQ2YSR9B79SgIBKEux0hvHyCIBkvwWxIos2V4JlY
Message-ID: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 4KsnU9QgnCJhP7WfvAn6zhWqs0Vhg0ZY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX4fCwI94VGQm4
 lE6EuLJlO8F9i2jwAUOknXDYgKn6Zhw/wIk5QejQuOxceqvlU/GyXtYsz2m3AIklgvWCg2Ua/zL
 lpcWjb1y+DsLiRphVqzw84w/7eHAavaCciblgsfnxlFmdjxDvTY7Y8S6glJ/p0BVv6+jaCt4ziz
 9cX/Thhi+FzktyeSsIyDV0rur7DxbI641y3bkYHJFyjGjVKtiEdR9hlUSwPx8ohOmeMrGsRoXnw
 HstEY8H3bXMmMkwuqFdly/tWk26nPnjdG+wRqWBKwcjtKnAheCx+6mGhGzH1xSF91NgzJUkwjDJ
 6jyxCRBDrkWUjABmoakvhQR0gq1uxJxXmoAT+nt/NtCfIxcqUi62aNkmMM2rIpsgQFhBIRawNT/
 UaUgAnlip/mfPGrp64cRmJsdtKklPwMubG2YyCc2hp4CLgM79iWkXhMt/BPxv74k4sY53T+rWfX
 whoImu606HBR2ZXv7YQ==
X-Proofpoint-ORIG-GUID: 4KsnU9QgnCJhP7WfvAn6zhWqs0Vhg0ZY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0MM8cCw6TVkG
 NLHbB9OCSJJuwcIEkEd0hMDwLgYfgRoWagCdY1v+JFVUe79/egzMY1GiSQedwMuxjBPgtXgKWz+
 kn+LBdzeWeu+6zkTuilJL6cld1v/pHE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215bd6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=5rNmgTNk1nC7loBa7fYA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

On Mon, Dec 14, 2026 at 10:10=E2=80=AFAM Oleksij Rempel <o.rempel@pengutron=
ix.de> wrote:
>
> Hi Greg, Andrew,
>
> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> > On 5 November 2026 18:22:07 GMT, Faruque Ansari
> > <faruque.ansari@oss.qualcomm.com> wrote:
> > >Hi everyone,
> > >
> > >I believe I took into account all the comments and got the different
> > >reviewed-by tags from the different maintainers for the changes touchi=
ng
> > >the files out of the scope of the 'reset' area. Is it possible to cons=
ider
> > >this series for merging ?
> >
> > This series looks sane enough to me. I recommend this for merging too.
> >
> > Let's give akpm a try because he does loads of merging.
>
> could you please merge the PSCRR series through your tree? I wrote it
> originally and asked Faruque to take it over, so neither of us has a
> tree for it.
>
> The series spans several trees, which is why it has not landed in one.

I was expecting this to be routed via Sebastian's tree, any reasons
for not doing that?

Kind regards
Uffe
