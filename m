Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057734;
	b=BLOg+ZP18pEl4aCAiFQXd3hlaiqDhbye5osPPIjMeBy+cnNcUaCx/JFFu08IcAwrvZxv
	 OyBEjFWffMNKdQQWOpkMhPsCvtFWkD2Rvf+XCuBSNARHDb9v7xIl01sCO42qWzOardCLI
	 7Ph6Ft+vd+tUN4VXDruL+kkL4RvWvZ8hMHEF0sBNsG0dT5CZe0nGFyC8jgtPh/U58Jgyk
	 61fwg5b8F15puDGf+Fs7X3EvXXaWiHQkAH7i23sIkXX9eyYbdCkb42xbkt5X2rPslMzzM
	 T4sdvnB/IGx0Z7rHvKCKmxYgUCcSkdIphTXcbBVoEUUdBMhjLC8rQ94hRs7V7ClWtqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
	b=CwlRTFVQatDtjC6zjVIyF6DeMg52QSlVWSLE3rT1h+7jCZiEYzWDx0at9c4ZqIFTWJlf
	 AqD2l0sxdm2OfGUfHsTaoAR/PQU320AKnnEJg9x/qlm05ka93+94rZqe+XkOs+5pD0adt
	 j3bbJ5Xh/bLAl5ssOc2YVCQLrbHfaK0P1FiCt2Dygvxf7Uo5L+QyUbkMCstefNu8CxbMX
	 jtQqdTvWBFAl2I047P6fVrgiHxZSUgR8F5E/V+yUAS65pvlPyaIrKT48CzgaWQaDvcLxE
	 jSFMagF60TGJ1nDWksL6hygjN2EEzmcAnTeeQE7gBvxn2gEDbg3SW1XBHc64FCuNQzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nl/P6u8c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLGb+rT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B06E606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 16:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B06E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nl/P6u8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLGb+rT2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkGXQ2837547
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 16:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=; b=Nl/P6u8cStyOFfcX
	w91j2ca0R2NBtBAKxZM+WULBeALKCETAaYCt6AmNXtJiutLwSWUESI4d9xSF+H4k
	pae8Wwk/1yqoHL12PQFV2w+q3bKC3UgUY1fuUByvnLaXJXCg33rU5ETyp7JDVX/A
	zG5CW+1b678l/mEoQzvqbU2NSmVQZhE0j6VapeZ2hHSBNqNzvXb4Y6sJn33wk+V2
	Zw+E6dcOVOjtYKxwX/02xAkgBnxxDyS2nOo697Kz6lMG107ztFsBWDum9VIZ+57M
	J7biNO6TFSuUAJ1phtWVE754Xmxk3D3DeEJ6e/8BUClnKLvha4J+NK/bCxGDKxYy
	t1c1tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477je5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 16:55:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so9414933a91.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057731; cv=none;
        d=google.com; s=arc-20260327;
        b=PuTZwLqmuWDDUwghafhOntBw2okIKt/1D59+zhXM/5rpknJ01li2XbcaSDczx6E+D5
         R1OMXNPWHU9z16PuIcO2Qc4jtyl69vp9alkSPiF8IdJYBqywjitCGozvZNGLe3C3DGYa
         8WeTKGKpubZEKG1n19tnIjbdl5EE6WOn1j5JREyjKq1gMTkRaKfHO1TOcw7SnhGg4jck
         gKL4NhHnVUeND7rhxxj95CixbA0xwL4JUeU1rXD7jltDvgz6qQPMG2Za8anJ5pRHkLtE
         Cu9Q6OTk2eyLYvFSVrdRBf5DEjYV2LuKeB90OHGGQZHnSZ/DgfABmw3Q5JPiqXKFj6dX
         N6XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        fh=8vtPKDiIdeD3HrBwm83KBDC9FQylwfXJd2HLQTxJRlM=;
        b=K2svx93ejRGJgBNFOKqfW8UmeKSeseP4xbD/MyTwYKYX0GRDhZK4lRkAvSpOkXF0V0
         p3txipuL7wuLwWhd+oAOQmgXx3/K26gxRhCAI3wsaNvgvh736+edxyMkzg92k+BafSuF
         iR9CfFEXlnpKP/YLQApVbRhdC4JC9p5hzBL1K9+Chuo5+30nt+EcUjkAj4bCXXFJw6LV
         RNSDXCzUkxfJISOYl1OI3tHQKjG7/lx0KLMjAV2/V0cYil3/pEL6yKj8pgj6iKfcvJie
         5UIkaSA/VxXmTGyAayFn9xJ2BKUohNH1YBwdxJdjz5kiTZrSNdXWJAgQuZvxzMi0xZ+V
         KoZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057731; x=1796662531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=aLGb+rT2RWAiODEQF2Y+d8oFw+G3GMWZdtZgkNfh5V84xaRUJ2AyMh47U1vbteOmL6
         lxZN0MbkekXRnGnU/pbfXRj6ZIwe2gbZjGHaSLKOADA0ajldEGfI5YLZ6ZebIm5LaGLd
         n2bH0eWog4v5EXCHinB6wWeIc5jGb7K5uqdEZqP9+WqUWb9cSU0Ms5xe/ZrEZTP1Cbde
         7OUIQKObNMGKAlBoIfNLSRznVkTHY89Q3r9kGaWqWYrlY8MpWKs6IipxYlhdXamgszWm
         UypR8B0DQ+MM06cJrqrGmDBlxQWqEe9Bqyp9MOjH8zwxa65JpgC5udG7kAW/2BCEpzHL
         Wj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057731; x=1796662531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=LbQQgiKl+6E11a7HJ39KzKk786hZZlx3WcUsmZjVLuTY+ra3M0WloJKZS/RO8mBEv8
         5zg+8jZVx1f5oVTefK3Iof4Y9yn9LqnDNVJGnZczIYbmHA2EusssxaIjIqknMj24vgSJ
         14PdfrmIinntq5ZJYSaYGb3Ucc9fMA8IFN1TRkr8j+jE6AUMvrJMe1VrLi+Frv46ygJA
         7EQ/nNdQnHOLYYXPDYtr9Oj1pmn5pi97mSW/EEsxCGu7PGlFahX5g6GxQ7QX0gPdDj36
         tsDLNBZKe1RA6ijdioC4HYfQ/QD8b/CnjH3fgtojYkz7qWv4iglRZgnl8j6Fi3aBd9Zi
         PrEA==
X-Forwarded-Encrypted: i=1; AL+hErEhezvD5UzyuNpiH6Xnsr2aEXpZgEBrBDBHDMl+8jYXhWC/0SDp+LezFaBrzAl/Ydm7QMv9PW9viw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+EOqf9MofnPrlFbj/PpwpMpCwqVPNgz0nCbj1RyhwmkE0oTnhm
	VOBuJbH9cf0QiMmy4D17VK5ELMLW9QQA94D2cNW+FgzRAEr1nHIm0EVHLhN55Zbwltjj59wb6sR
	6+otUpzN+eyDA6J0wy14O3DCcSoBUzTk7F4J27a8H1rQ7r9Oee2M+eV9jtwx7hXm3v0xtK2tbYB
	SiIqG3zqCZaeFF19ytmtdPg8nQ5XDpW6OppbtA
X-Gm-Gg: AZFdTZdRgVFKVQXzFTAYmb9XS7Hiz8IjThxYXWSWJxbYslk/5qDGNPF+P/rz8WvwiKM
	4yxkkHr5f/A3k9Toi6R0iETpUIxqYkLc9gu0juRMVLBttzVwGoGg3LbPofADyCSc8ZeIxlueMdz
	YyWMxu9NRHWufsGoSLMBGngbqJtRbKIGzchdPAcN+gnsxa6Fzr6iTsARg5Dw==
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b41c8fcd3fmr31511600a91.10.1796057730726;
        Mon, 30 Nov 2026 08:55:30 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b41c8fcd3fmr31511561a91.10.1796057730181; Mon, 30 Nov 2026
 08:55:30 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123084218.673382-1-b-padhi@ti.com> <20261123084218.673382-3-b-padhi@ti.com>
 <CAPx+jO9LhihGLHYSFR4Wd8GhOu_AC7tE49OJxrVEVAJyEDHhiw@mail.gmail.com> <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
In-Reply-To: <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:55:18 +0100
X-Gm-Features: Aa3M54pNwoGBH81H0cJJQ089kg6WdRtnhCDMbb71uxIebi5VwZfIEbNXbfCuTRY
Message-ID: <CAPx+jO-tpVdC+tQwgGsBOsEjCuco_d0G7re7fGbB99au+s2jmw@mail.gmail.com>
Subject: Re: [PATCH 2/2] driver core: platform: Allow drivers to skip PM
 domain power-on at probe
To: Danilo Krummrich <dakr@kernel.org>, Beleswar Padhi <b-padhi@ti.com>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
        pavel@kernel.org, lenb@kernel.org, ulfh@kernel.org,
        sid9.karanam@gmail.com, afd@ti.com, nm@ti.com, vigneshr@ti.com,
        u-kumar1@ti.com, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: jUM7M-JkxIeJVF-psyVrRDggSJ10natm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX3e9gfadwcRDW
 zOChh3Tu6C2ddU7v92ZklxdpBra0k9on24coRwnhuHtyTUMtWwSbtwg6Ep7bONivat6GuRzQ4cT
 73Z8UGjk1y82fKxPLKQUjLvZinkHsBg=
X-Proofpoint-GUID: jUM7M-JkxIeJVF-psyVrRDggSJ10natm
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0daa83 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=S1ujOLA__y-L8TvkWQMA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX4yauASqy98ZR
 guBjagot7JRmOKdH6G4yQC31qxR9Ibc8YG1QBj75R2UT0j+19k9B4cweCiO3x1FTo45oN4yA9iP
 OBnOMl87lsi7RGMinFw950Ogl5HMLYVXbqtwg7yTck+UwcFByxwtXALIFoYDTd7jDg/XAj8PdxD
 6K8pvsf0HBQq/GNNL2y56fplfZT+OY3IeX2vnupcFZZZgUaoTEFI435/1bl2bL0rv9JTijHb8vQ
 M1QnlcHHGhXnZ2MwrBGMPyqdNMpTWAN/V3HK+wgD6zgyomSqSjN2ZFV9lTeYD7bw6gu/uaxvtrs
 7ayWVBWqAQImbRRO5W6QnbQn7XPg2Q1tO3MDQMda5qwCfNUMiZiMlkT5MDuEyW12vdxvDpZdahb
 4SsJefpAR86eRLAAhj1nb8YzEItA0ijsGDKxBK6cHicKasE8Mg++SlELJTT7UUI8kYGGmF/Y/4P
 OMwDCnvVXep8oYksyGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

On Thu, Nov 26, 2026 at 5:03=E2=80=AFPM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> On Wed Nov 25, 2026 at 4:28 PM CET, Ulf Hansson wrote:
> > On Mon, Nov 23, 2026 at 9:43=E2=80=AFAM Beleswar Padhi <b-padhi@ti.com>=
 wrote:
> >> diff --git a/include/linux/platform_device.h b/include/linux/platform_=
device.h
> >> index 3bd0f1f0d8704..4d1679c4ea78e 100644
> >> --- a/include/linux/platform_device.h
> >> +++ b/include/linux/platform_device.h
> >> @@ -292,6 +292,14 @@ struct platform_driver {
> >>          * to setup and manage their own I/O address space.
> >>          */
> >>         bool driver_managed_dma;
> >> +       /*
> >> +        * By default the PM domain of a platform device is powered on=
 before
> >> +        * the driver's probe is invoked. Drivers that need to configu=
re the
> >> +        * device (e.g. hold it in reset) before its PM domain can be =
powered
> >> +        * on must set this flag, and are then responsible for powerin=
g on the
> >> +        * PM domain themselves.
> >> +        */
> >
> > I would appreciate it if we could be more to the point. We should not
> > need an entire book to explain what one variable is for. :-)
>
> Hm...to me the comment seems reasonable. What do you suggest instead?

The comment is reasonable - and I have no strong opinion if you insist
on having it like this.

Although to me the below would be sufficient.
"Tell dev_pm_domain_attach() to skip turning on the PM domain."

>
> >> +       bool pm_domain_no_power_on;
> >>  };

That said, I made some more thinking of the $subject series - and
there is an alternative solution that I believe could be a better
option.

Rather than controlling the parameters with the flag above for what
the platform bus should use when it calls dev_pm_domain_attach() - we
could instead tell it not to do the attach at all.

In this way, the corresponding platform driver can manage the
attaching itself, which allows it to control the behavior in a more
flexible way. We already do this for devices that have multiple PM
domains, so it would be kind of consistent with this. Instead of
calling the legacy dev_pm_domain_attach() API, the driver can use any
of the below APIs to manage the attach without enforcing the PM domain
to be turned on.

dev_pm_domain_attach_by_id|name() and dev|devm_pm_domain_attach_list()
doesn't turn on the PM domain.

What do you think?

Kind regards
Uffe
