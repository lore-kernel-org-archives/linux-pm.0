Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823081;
	b=KnrfT6RzAYDZsaImcVZuDTS/oo2kFLHi8tSTPH4mAJwe8f9IlFBIfR2Frtgf7mYksFKE
	 Rx/IgTLFOitvVPjd/3oANeaNwRr4KvuWj4kZ03iP/e3Wr6hGTAITD72B2TdoYM+128Igj
	 UHCK9iGAbBTMSBcDUNgago9HAzxFnY0vRIh0NAk/Pv8rVA4xRaU2EmN4jSZ/fzVla5qzE
	 gEVYCXHbWkpOEr3lyllDGHw7W67yEmTpsLmDGFY7NCe+di/oEx7xW8n601UZ7asubOdpD
	 PSitblpBfiCZNfCXgrCH/3zwTZEafcwwGNO7mM2AXMHS9BixunCgTBAM/uBZXdA4grQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
	b=cxzPoGdsccr7/AIbmaZ8T8c7CPVPwsJ7kW8ECAfes3qeRvtq44k1cWvS1PB7T78Mf//9
	 cjJBrAiIGI+0TRl9dPSEeiuFWWRmnsOrWUVY/fluOerT/SIMbfaM3QqZVQqiyW+Fsqs1v
	 Xg1dEHKda9yfZApTB2PrWPxyzhAQP80ZL9STG5rTBqbUVXWKPhfsQgPI+Xnw4desdzP+x
	 GejIgQ9sd47ocZ60ZebDMCZOgjnm87nKGkzS+gGfh3OmH30e68p7F1XZJv0ofzRuGvEym
	 0TWP5mRzVROQwg7+/sa9iMibrBV6JaqMsfRhkjI4esngY3HFzbDTpqMnYxgFkEsZX3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgGmbkDq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A23606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A23606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgGmbkDq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMaM1498673
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 13:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=; b=I7hGPT32gZZXqkRU
	0YMMsW52Ue7K8I3/lMfN2N8HkaaskvYZF4EgvpbSsCSocDMuRiptdg5M2t/maEv8
	7H/cz4SWLN4O25+tMytKnsLkemsTtWgx+ttiyQvdosgRqVDIrHFiR3bVkjLnney/
	uso7rzPY7pbL2rUXPQMgrYSWwjJge1Iqie4ke+2rPd54+e+nnqYq5V24SqxN2xXJ
	ui6RCFn3Sf4myXY8PSZoILga6utDFyK6Vw1TunJ3W0m17xObIsX6Ti0gZ2C4mGgv
	Onuj54sbdJg2ayWR+mhEi6HL/TxyhliT++MOLDG8KEi/OlPI9fHMcauujvHRWTt6
	vEJ4vg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bsug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 13:31:19 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so9098975ad.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823078; cv=none;
        d=google.com; s=arc-20260327;
        b=luhGHm/xs9QHICksR4tG+cBT3TwivN4H4rBVO6xqVNIjGbDqVk04UY0b1UY3AMCbhC
         cK3r8WbCRT9RfQNfPi07kKVdIBjYt/7lkaCGgxsAbRgd5M8ZfcpHwzwWgIRgyB1DCabM
         63waZieGcr3FwaN9V7FMbvqHe7Qqidfjbc/8MmyCnDHuYgK+Lg+HM3U2iz0FkBQ2iRRZ
         dhUVi6qDyR0Q6OAan2+s83vzcpF0CyKpgfWOz8RD3GvlyxaBpugM/7BeUFIfsHrNt45F
         m2P/w7GCPjuiIKbJs+5/E8VVxxcbcaNAbgULYca3//MKtJy2yM9qOiWTkGXxXLnJvvV0
         bkpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        fh=lD0E17ItXErw/3XTWb3Is0r8VxxEWLbLa/VCU2bVzgg=;
        b=pKGJuKPhnS1wplNErHOAh3Mdr3guVIuxDS2v0Pb3ILOS9Jpb5SVAHQHuuhllP0v/sx
         6lW1+M7dhktqG+udwvUAw/WPtiwU/SiqDIK/QMDZDEJhaQC2KRpzCmfrEcNgzvjF1Uy4
         QmBQn8oCXxoCONd+4yili0Y1vkhWIw4lPuK7Sr9aO4N8JRsPVukleFaz7jE9kWdoZzze
         3hAV4NMyK9CJ37Asa54cYKi7Sdl13u9qRplNNoo1xkjQEQ8grG4wHj450QgSiq1tTALk
         8CXv+9bexwtQRQpTee1TlZe+06a3SM/9lHOjLPKn8uV4vZb3saHqs3/GkypmdHDXaT8m
         Pw1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796823078; x=1797427878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=ZgGmbkDqGFNRgSU5iosx9vW6u2QJDLCyMnEcB7LDQ141pPdPq3zOpTKAMSrHmlpb/R
         RSXJHAkHocSpwWziJ7Kgf3QpBJogQugINytkzSHSAW3TalCvF++9OYw9S9XYcvHGqOLe
         RLAduwuLpyYTeK5x1tFiplOPrVOKZhrurRFk4Ntg4xNWfayRjE6P66pFEvkYqtgTagMf
         VpCkID+CbAMvIH9FE9W47TVfIB9IyUwTM9rhn5q4QHIMZnSR0k54pc0YyxszUG7V1hT8
         9Io/OxwvNZmFfG0qRiS/ql2rGm1iPaEA7GGrC2YhDEL9tjtmXUDENlOYBlK937bdAvro
         TOYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823078; x=1797427878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=A61GP7vKVoK0JCCF66GTuvi36s8LjDd4F6ofQEYIIXPCWc0X6Ubh3X+REQNX0rtFAN
         IXFAto08jIAch1T+8Y3qMt0Y2xXoG5oyWncN+l8HOiY6rrU7m9gUisURxMEoW851M4B7
         FO08BQ3xaxK/GXOKBQQoS8+2JYVXvOtXXhi6A/P/U07QnpcAmIL9NL3Ta5YcIuZG0qQo
         lpl+9Jo8wPe+xyn9TB/18Viltn1B+1k6m4jNHFlQD4ujbarRLg5T+jZVf9kUIHvnENCB
         c4nwFzsJm3pFzYV52FmCxAwZckIvyDEnuUuOTLgeCy2Ax8wYDoe0dgY1nlc0kCrZbHmH
         F+Ag==
X-Forwarded-Encrypted: i=1; AL+hErFiwboOlT9lwMSVuUqIKlLXsq3ItCvhraFBPHq+fd0Ato6UpnK0suAByLeeU1sm6w65GgD0CDar3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtwuiDKZMtBr8UrOspEAc3TF27U8gx0CnTG1TuIfuuybE+Xwwy
	N0GBi6IipEqK8w4jJys0E/3v2Prg32BKChTGauDfkanNwT7F3pndULpMT4sP9XTMYfX2RJYYn1X
	gK9mr5rTMJ1INYlqsyMZ29nfRbSzh5U9Od4BgYfDT0hEN4mGaa47smTrT5/h2M0bo+rUErZAf3N
	+hNFtz4s1azkVV7FlmDm8NhyNYRrnFY9idlMoJ
X-Gm-Gg: AZFdTZe7EPfHo00PtHwgEKX92CuWVZIyZyodFlkdEeXeasZUuyAdO00eAV+gnSzi6Ly
	OBa1sxzNzVUpVh0yBZW9YYRDJXY1WyyFWAsGd/bXKu39N/utwLpMBqZ3lTMWt4SvCSxtQIV2D0i
	AxoK+cFQlzpjYqkY2L7CdqQVSB7PipxopfJ+cmOAvkbk/p6lcLF8CGSEf+yg==
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f42c595e9cmr29791675ad.50.1796823078542;
        Wed, 09 Dec 2026 05:31:18 -0800 (PST)
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id
 d9443c01a7336-2f42c595e9cmr29791275ad.50.1796823078035; Wed, 09 Dec 2026
 05:31:18 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
 <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com> <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
 <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
In-Reply-To: <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:31:07 +0100
X-Gm-Features: Aa3M54obne3Guc1168oV3_wP0f6kyfKi5N-jrrKQpLMsfXCtOlbFGu4Sot_s_8o
Message-ID: <CAPx+jO8ZeRhUu20ftUHo-8mDO-3vyn5bq0EWuS6bZq1PorJtuw@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: XPQMclqopDGSLFFHm4VEjoMH3VnYsW67
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b195827 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=15mrJedtZrGEv3mqjZoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX7ALc/nTJY7RG
 MuTGy56yd9bELMxJRlG5l/xddEHEsKCBdp+eqiHTx8YFswlAz5uEUzMu+mBigTRRL6iCYNzWyrQ
 RAg44AO63eCMtxP0f40yPNFSAEiuOGej70BHywffg7exla50s3nOxya/8kUpEk3hSaNCt0CtgHe
 zRl6IMLJHqRiPcjECjcvMlqt/QUEttWphoxB+8wyQQ88N4MN306LL3pg2Hw5f0vViGp3LnmbrJO
 8nNZfnP0yvxUTOGD5vCIP7gdWTzuhVojhMXbevZmNFgR7CFApVIvrA9ZCn7JB+1gNEfn8pixdhr
 80R6IOgVK4jFrsl/apXq5grOzfuozChbaBL+AllbwQ/9Ssx8CAHUJoIn7aPQ7bVUSW4wYaDu5pF
 Ao/0Ppoz6O8tdaEI82RYyGXTxRJeviu0DlafNw1npAWqXyfYrSE09d+Zee+nrKT0Tbj/1mM+Ffv
 pCG4zLxGcCLyoujkf0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX88G3lbGx+Df7
 Mm3mGp78SiGAIbJt439FJAngrYVaHazcrD4n563HUmqsS7EbeTpA3IRZqnCj0L+YtMUjHPlZ87I
 bj2ur/SIc0I3l7Zguu5X2b2NaVq0vus=
X-Proofpoint-GUID: XPQMclqopDGSLFFHm4VEjoMH3VnYsW67
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On Tue, Dec 8, 2026 at 7:26=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> On Tue, Dec 8, 2026, at 18:51, Ulf Hansson wrote:
> > On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
> > <geert+renesas@glider.be> wrote:
> >> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> >> > The message that is printed when a supplier is waiting for a pending
> >> > consumer may in some cases be misleading. More precisely, when a sup=
plier
> >> > represents multiple providers that share the same OF node, one expec=
ts that
> >> > it's the provider's device name that is printed, rather than the sup=
plier's
> >>
> >> ... the actual provider's device name ...?
> >>
> >> > device name.
> >>
> >> ... than the first provider's device name?
> >
> > It doesn't necessarily need to be the "first provider" that becomes
> > the supplier, as that depends on how the framework decides to assign
> > the corresponding fwnode that is used for sync_state tracking.
>
> Before this patch, it always printed the first provider, didn't it?

Yes, from the genpd provider's point of view, that's correct.

Kind regards
Uffe
