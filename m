Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987443;
	b=Ee47fzOzELOME6Zl+XXcEUqXYTx6G2iQmA5UGb6ckrBRwNIQGJx9tbf1eEhQF3BzmJro
	 4w+K7va749oVMJ8qv8OqQsk7zPOMNP4z9937ADZK4K/L6ScjMWWty2uWZ9sYEhdEyaHl+
	 uG+LGnH26Qt5ihPZMx3jpfZVtrLC+tJSC8ok8saCn/NigXS77b0l+Xc22C0nMPwXjfPii
	 lTRcFxVwHEHaDhEmhd5S5GY9n2drle32Yf/DESdJMzlmBjH7U8DrwqdSS0kAh0Hvn24qh
	 bIJ0SxxpgcmghoypZa2xSbghPBaKuAwXjbtSZRz8GrCrq4hUjbrHm/qn9knLy3G7tLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
	b=VDgJn+JtoUYk+5rUBpcbVku/r+B1pszIUvD2z4UNDKsr+ab0MGHuw+0K+DaBGkJpg2DA
	 dBeDBBFqSqYJm6qBDuHjLwYcVmeC3Zl48WyWL5mmd1GpUkbn2jGFZdkhFQO9LdL8Qk0xG
	 KT4yk2ukC6tmJTq6XtsZE2wD4c5MD8PUSQOHsN2bmaS0f2raGtK6OI74myxxogZS4bcxP
	 txcQWZJBnVoksjN2sCjY0t0T5UrGLiK4YOPQVWZyekglRQFvzPGBW8LsLwqixvhINCuBR
	 wvN+Q236HJoRwraCHUi2h0HsiwJQ5G69GdWmcQcvWxRJ5Rc5F3WgeSUUyz67AacGVzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4hHqFhM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6nZbTWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F84606A325
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F84606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4hHqFhM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6nZbTWL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4UH1473653
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:10:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=; b=K4hHqFhMEgVJ/wCy
	58fE2bI5u7Me4/xNcvLEz5EDYJYQ+eENrUSXq3nY/8SbyzuIhC6J8YATa2SO8mVH
	dpt9xh8voqyquECrsuNYD5IXFNaFaIHRugGimiI6uzTuqHjUWKKfiezwTurCCVXS
	othE6cHTMDXxJYbZIxIQifwYU0OYFn6orgsjLjdZ3tZD0VV+ibomjcrS5CV73f+e
	VafvVlL6+L2BL9eIRdgvidw6LZ2wdz4qyr39WmvY2GKMevBZp54i9AxCn2xt5AUl
	jfqdomE72fl61/lPFhw409mYfet89AmyDZ6HoKkc4YC0oC9Wne+s6ov7vKvgHd5s
	3CqL1w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf10mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:10:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso9987505ad.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:10:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987442; cv=none;
        d=google.com; s=arc-20260327;
        b=kvzh24fSXdKJxz1wEO/PD4NBII/SyBqVKylWAm+qcdNbsyNjkR/BnXUnkLE9n2+p4H
         OVpkKT3Q0l4QJVuehRxw5bDgnN5+thO0p+nYYUgXJvFU6sDFzhiGL904NRlDGsAFJWqY
         4gO8RE5svCtALU6udupTQtRha/MycXicU34p0EGoRrOtytgBFwoe9hEQ76vTynQ6Fn2Y
         HHOdslcARNYDnF2a/GYhPyX1+n1tNk4fkWYclMM00GoGKew03V+c3Jtxd3EU7OucslE5
         SfwvIa/3NLtHlVR6UKi2NcMIauUdev7Riq+mI+Oafqmu2MymyITuETrGXUJ0Z9WziuP3
         D+SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        fh=2ANwdRRc63jgfhMoWqTeDumhG5kZIWFKFzBsJLqAGbY=;
        b=hGQndpP62jY2PWuyXcf0pH77Bad9eu4OLX+9sOT3F5KZg9W9lNybgWR/OLqM/FZ2x5
         dESQ67hThUZmKx/UXkGxqTbRheGe4pe1H6JZHo6YovQuCHEr/xzQljGA3DsJNJWAiqRj
         fS9aa2Cl+1BjyYQIa+5m2RsjhhY67L7FLVWRrjw0VFmc8sm+UJwKDd0+8eeycLyq3JV3
         bcFdRYDPJa0nU/5A7VyAiD+TwTTsVixsOR5iuSOdeZ+yCavcjOqAZX4oESpfHPRZrJd6
         hc5Q01batWXErBkbIj5AHNlxR8I46fE5VE4bmjpO7rru+KABmLSi6hPhM956sD0dUGR4
         NPeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987442; x=1797592242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=Z6nZbTWLphhSAN3nsqPfG/S5qjf48CBB/0KFNB/m9IIottw+ugDOP54TcKrGimCgC8
         tgnMLFYbIzBgKo5kclPd9hGvYuyJTd27//JMtT5G6uIGUxChkbuLuiFyoNuQb6HI2Vt1
         gKPDiq6SuFXkdzP7DwtSWyA9/s4OTAT9HJd09vwcgVtixMykXfTN7gAbg3UdjmLOptA8
         xekP+btSQZwjR5Nzz6AQCdVJH8m0V1uvs4ujlCSJyJoXJRT75GGMB4SeLJ6LzB2muNQg
         0EWJXOdJAWrLP1B1H8jFoUS2j8alKRcYru1mhNcw+fqkhZM7FA8K224g3/hgWSaetOpn
         lx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987442; x=1797592242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=i4c1M6PtyDarzjFRSbg6yPg7SRRinA7O2H9zCEWAdZk5SSGubhRGeiaP7pvJQ1CIWN
         f+C6Rmzxwny1DkIKIOn8DeP23i0uNZ1JAExyUXdKALeMG08rt13e0ZbWcKKeNtS+CFwb
         cRTYCKIG5GH4lSkOfZOEJeXQqpVGOWq7zYzuGRAh4W+fNF8dpsTAkpj32ol58PKE7H0A
         OKvROsEW6kDKUl4KP0tGLrbo5nRMCliNjqK1p/BUA9L2ywQ9jgmUYQv6JDwJ5v74dQLW
         z4wCiOQ2WOi1f7zvb+YJlZWm6avcasva9yeohZsT+VxT/LBzJyQwsLUKJ4k7KfXcfYZd
         cIuA==
X-Forwarded-Encrypted: i=1; AL+hErE78CR4KHBIM1VpOHqRSgZzSP9Ji0Vw4jbfZgYl0HAW2qHbvecT2vpCjqQIUD6HLL1etWBwUxFLsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyN8fCaTWyGTZ645p/m2RiXHOndPXGHpiB51MCyO+WZ11rAhvD
	9dj8ydCYE3QCsEWJOH83k6UO744c9k2asW4LflH5OkdMRF2f572sIWo57cVSXwwHN0V+1ZmHfGu
	3K/xsM7cBDcqy2t2tYlgJrQRWgf+UqcNHmfurZgSKFj+0c5dPzPX4ogAH6IH9JDIEzLFnJX7j0g
	HnAZJXIe/j7GD2INKN0k3gK6TxEDz/RFjyPM38
X-Gm-Gg: AZFdTZe6o9FPpOV66IxhKxlRxCGx01Bx1pvNzoPEhgqjB5mUBKGGiXO3V6hZpJYT0tr
	aef5p77SZhYUXjIo1LlEJ0LtRqB6sgoYN4IRkI9wIcyAjhfkvznnPPKzQS7DrFoaJ5q04swuQF3
	gft+2+xZtwCjG2H/Nb56DEu4donf3my7UoGYbspwotRTjfvpVb2aSp2BHXLgQV5yvRKmmQ
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr23828195ad.27.1796987441887;
        Fri, 11 Dec 2026 03:10:41 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id
 d9443c01a7336-2f47bc508f2mr23827985ad.27.1796987441447; Fri, 11 Dec 2026
 03:10:41 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com> <179696968787.51584.15403150573113214875@gmail.com>
In-Reply-To: <179696968787.51584.15403150573113214875@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:10:30 +0100
X-Gm-Features: Aa3M54rEsTQupQepP-G8mlK2yxvvScDVk3_P5NOPnZXNQN9RaqNnAiiMM9_upcQ
Message-ID: <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: Lee Youngjoon <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX8J2AvxC1/m4j
 nHwmq7ku8nQrcZjNEnyoNtbnSlJD6yQo9pTM/XcTbXOvlwtVPXgHS+rNGZ8pdfvwOmEy89qjHqQ
 yzv4whdd8dWPcqTI0qw6ITWmz2lWCh8=
X-Proofpoint-ORIG-GUID: Qf_ulfx8QPmEuifAddYuILEzlqqmuEMc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1kYSVDDvn+F2
 M289gyAiIw3fijYmZudvIfB62oW6Yj+Dk8U9FmS3jhwKn2qNiSYV73oXaUaRdd9U6j+TEqxdNQS
 J2g1d/ygbUS18fBYNoJcEliHvdhBa6aMfBT/Pm9s+5OkgmIMNeWi2snZjiNfxzVcVVOtgEdH2z9
 vJei9Yw/5pb41ttiKCiK53JbHRmX9lvUzKNVANNw0NxG28CwEpACFXYu9EO6UitphGWuewiIHKi
 CTdR+T2dPXXwhg3eJfSq/o2uBRnGMibhXJJ6evi3xQ5Gn042tgOCzFmfwBrq69gFv2pxiqFlw6C
 Yz5qxkMHvLv0+/lu5fmj4v1SZJg+Wu9LKxSy4H0cWboUpNVuXsqRi2+uQZLc9mRdJOZYrQJysrU
 uIuoJ6SKnpsZpIyWkjXcFAt1FwHKJ3cBYffo3sBKdkKlpRexcSYuPIwx3e2sSNB41S5n45d2t3A
 8yrdjMODNgEbyiF9xmQ==
X-Proofpoint-GUID: Qf_ulfx8QPmEuifAddYuILEzlqqmuEMc
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bda32 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8 a=RGzIOliKFIMUO2UW4zAA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

On Fri, Dec 11, 2026 at 7:14=E2=80=AFAM Lee Youngjoon <getfeus@gmail.com> w=
rote:
>
> Hi Ulf,
>
> With the cluster idle state enabled, pressing the power button to wake
> the machine brought up the boot menu. After Linux started, its boot ID
> had changed. The previous boot's journal shows "PM: suspend entry
> (s2idle)" and no corresponding suspend exit.
>
> I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
> Image and initramfs, no RTC alarm, and about 30 seconds between the
> two power-button presses. With the original DTB I saw the boot menu as
> described above. With only the cluster idle-state reference removed
> from the DTB, the login screen came back and the boot ID was unchanged.
>
> In a separate instrumented run I kept the cluster state in the DT.
> CPU 6 selected 0x4100c344, and the diagnostic code substituted
> 0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
> path returned 0, the journal recorded suspend exit, and a power-button
> wake brought back the login screen in the same boot.
>
> This narrows the trigger to the cluster-state request path. In the
> failed run I have no surviving trace of the argument passed to PSCI
> or of wake delivery, so I cannot tell where the reset occurred.
> Attributing the failure to firmware in the v3 comment was too strong.

Okay, so it sounds like this needs even further debugging.

BTW, is this a problem that has been there in the past as well or is
this a new regression?

Kind regards
Uffe
