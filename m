Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505451;
	b=O+BOQ7iilSyRdbBsbfW8Wkbp2mqv9EKZC0Bs5h1zTwMKHfN4Y49P5oLoA8+H9n34Ij3d
	 5qQwF4028ALIL/HF2oh9X8mQrWL6RMhjAXsfJoVyCntNyGasAFfYBxC2VpcUASVrifJIG
	 NMPY6BVtf/dUILG291yVoG1f4miFPLYq4bgI4G9za2FSsUAuFAOtAybl2BM+1PK5WBS9l
	 ZvEJHeTpB9YUYeWlTAeWu0+/hqXMGEUkbtzjFKmhoUHRS2BszXE3CVnxCnEdrJ+KLmG3z
	 hbhbGTFYN+6z+CngUe/X3aPycPq1xkB9yZM4Ga9PwD1IrWeDTykWSXanNIp1C6f5Q6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
	b=VXvtOmM+5jga2XZBDmHOum+tzQI8DYM2UUP6G6Lf958mFMWNN8NRBH9askjzwzT0oyq7
	 p6euKZlpk+DiKxE5n13hfhwo/+VTpXOzm9MVLxoRHVe06p/UpVjHiVhWGS0k43EPt58LA
	 iHEbefdteIkI+E+PJSi8UjOhQMa9uL7rAOvt2EOXhao5NfTEwD5VGU68jD7CHjB69VD2/
	 R4h/WqFsgJAoLTFH8hOH1ocAAHzeWh0znT8ZlZIGzQ/Mkyj9t5fJG9VZzxKcKyYp1/3nh
	 FyZwlxTd4GCZzGR7g03Q+VIT3h1hLmtGfTsk/kuDTtJRrkn/s5ZxADduXsUGH1YTB3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exsw5jAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B161606A32E
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B161606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exsw5jAE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoMRh1239955
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=aFTAaygD+wk/uJF/
	Y9WC+51lLysLEUGXHGNZyANqTf04lkmkoDucNmp1jrHZFylSo4Q+2Geb1GT4PsCy
	TA6msA210zhkCCpCymAZOdDqANzYDesUU9LYSDsyfjusCRiwzfmrLv/2KyPXrYWO
	yUPdJRLHe1SibfSGxD68SNYwL4sKitrTYw+Kv9JtlUr6iG43AqNCnyGO9dWZrGvK
	mg6zM69ySTrrq5Eoh+ppIzCOgmkE2dX/tQSo28/cda1m4XfX6todWS9oaDP3xff1
	Utl/sF4+8743ywojp+03hmz0hpD5r9VXAw/3gSpqhzl+gTW6FEDIqVG7XQB7HRUv
	Skdc3Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegdg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:04:09 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so378667a12.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505449; cv=none;
        d=google.com; s=arc-20260327;
        b=WU0IIHKDscCvS1pRfBJHr85ikYG14dFIVefDZEPcE7NPbAJRYh2dpkfCzAyEhMLkVU
         4pAqaOfN7oOR0QxggdaPBZVoBYqAhIvRd+YQ+BmAnCUBAXZyR0cwf3uZhvhyXY5NnFQb
         WBSc6m9D8akYKWtFjGiC3XKyz/YzOzsbu6TgCGUid8U4oSecVbRVeLCvnAxGF/Vo70yn
         BmtfU9enZaFpOagM/ZbuoBjRnZQVwW0lZa2KX3/u2dfvHzcuWIIKdq8QvOFtsFMxdA+2
         XRJJiNIH/nKPGdJAj3F7BGnTmjd0WvzAAh8kjOgIWfYsP2sirIuH0lsbE8E1pbGEpEtS
         49Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        fh=WOZ7FWG492gQU6Ih3DC1MRlqHlL0EX4xNgL7B8GB7t8=;
        b=hRagGxRGZRnk+SDdsy1oM3VhWCkfgYBruE5p/HlS2RFipqvTeuVXz4LhyZJ4KcS7Cm
         pakkSp2bY1wUv22Uq75zzxpXRAGofHfaQirJTkjvuSSRW3JGJguXcV3/yHKEYJh9Igsw
         a0y01DyDy4PWaAWjJjjlQlgmaeBMTshY8fKHQ6abtUZB9j5giTIlY3d0ODKp/D40bEM4
         OVwmtyRaEWYK7QU3cdHWC0b+69X7LDXtgCkV3DRFhdwMgW+RuiEPqrrkPthHPV595leZ
         fUsav28oseBuOIamueCYopswyHUE85guXNJ6H3v4iw0XzUe8T4ZOd3iWjhfAdv3EVa5P
         QB1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505449; x=1798110249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=exsw5jAE4suYKlB0cz9L2HbT1fogzTxcbMoYF/HuP06BKVFsrhJthU2wNZcuKp7VbC
         UWNF72UCCiPBe3Y8Z1/9JH1BOIxDDGWcpJW5a79NHZ23oFTzpCQzXboCYS5RLmLKErDS
         QdJ6dc3uN2x/eo6uuACw6G3Kd8VmiUykPgAEoXwbyKJzE6s1iiFTrIltznsuZe7b4jGh
         7kM6yERr2tFx9oVgYGi+UTKFPNhdkX9A3HGDSOKufTTuYfOHmxdFLxSq8JUz1xjXuwoc
         1uMyJGsDdPK3AMfyIlM/Fzj+J3Q1TJWNQuZ42S5oU+2uMijRcG0R2vuEhDdjp3Yx7EiL
         jnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505449; x=1798110249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=Sib/H6c9d8gKMvteTdbIg58gjA8FWDOxpJ4dFL47VslxrvuhArjFrauGP9PdGcqkd+
         iiiCfAN9+fYN2FhTSFi9t/6WupNuEei5vFurPH/qYURQW3/XOjknaZhIhl5GnWsbkKgo
         VdfeyMRAqZfioTjlRyBPV6Bt8hu5vd8P/T/lj7t9+0f5iDXWQuJerySlPG4mDD4UD7RJ
         74c9wA9aKHLwxxC6vmEwA9sC/uwC2zt8v7CCsZQ17g1loIt/iG026m3v0WUG6SnYHtJ6
         8Xzw4tDKfFnAeKk7orn1wKEo+3T38qAxZJu3XxEuQYLrxJTjGER/l34NrfaEx7FbKNyX
         9axw==
X-Forwarded-Encrypted: i=1; AL+hErHmKxMD/xFBmAnPq7meLjN7Y8JSpTttYAUSYwahc/x5FplUACZBvctOiwJ9Ap4R/ce57CcQ7rY6sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAqM1KdZErVEwmA9L5pRtGFLhcNJsARyf0oRGy9KJwj3c3AnGr
	VROJVjPk6zVwAxKq+jJissiY8gPz06Asc+QQBT3LUS1iJ3eC5I4mqemWQaLMeFya80xGWPhfFoj
	VG3wbX/YMp/j1r+1+Vu/8IsUYmL9THwjdrRQZRmPjYj63HAblBy6hFKqyB1ovTjpkm2o2C7Vz2R
	8v+LniWBHEAA6YxH1kXdNY9aKCig3NXVMnfJ+a
X-Gm-Gg: AZFdTZfrfOifcpP45Ic67LbopjetqmvrLNMnvHkEU+XBC+6xMBMv88PINJ0m3uk89R7
	LfRkjJp6bx4n8Qvix3imkdTg88uFVBbJI4Y9jZkVEvli0B45qrukiVeKiWLg05WECZckYZVl414
	X5u830+3tVt85prUjKrleZQkI5YyUteaXm2tsv0A7CSbMKaDqVW4gxj8a08fcMQ5OjBM3r
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr1718776637.4.1797505448889;
        Thu, 17 Dec 2026 03:04:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id
 adf61e73a8af0-429e58fd8fbmr1718754637.4.1797505448415; Thu, 17 Dec 2026
 03:04:08 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com> <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
In-Reply-To: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:03:56 +0100
X-Gm-Features: Aa3M54onpF-dFiyDy-AIWORoT_Ti4qQg5Ne7pXWyie1oi3OlACyfcwXZoXgaKxA
Message-ID: <CAPx+jO80mWVdA_i65sb15DhrLh=2TLq7KcNEqsbbeOc2=euaKA@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, Geert Uytterhoeven <geert@kernel.org>,
        Brian Masney <bmasney@redhat.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX5kdy731dlN1+
 letcIwsrZwarp+gA39uq8onKbxWGSFrj/0JCkJBKvhIIZd0P8UH61KrXxr06zULJM1ZQyuca57E
 Zni+HEyWdcknKXqp8vck5aEgpNGkHPU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1E3hLVwceAnK
 7ytELPoKwL39B41b+BoOrq5dmJazCxOqH/VaiePnJwSXT2pIPi3TwvdDf5va2pLVmVGbE/CneXV
 UyVW/+SBzFNaDhLANp9cAsIekYcALuzQYijg5XP9CrH7jZdMg3XvbSeyT2jTZjmu+/8OXSCdnxZ
 kYxRpDr0I0vbZoiecflYYWWbKSwZWKoUozOYiE7Z2remI3pru9qoBbtB1ABO6pHK0ylzOofLRCA
 a81Vs9Ge8vxVki2nbsppeGOxoUZ7r559Ued5okhiIoMv6hrvFBgo7Xmi2yiJB0GAI6K7+9+N/ot
 n6IJtCnZQZyxAVI+z+GCIhx6oBimEkATY3sMcICN4HbCP4fj+yLHyciOTX/sJAdQwMjg/P7emUn
 o15hprVVwd7YKOznTRu/0tD35VuYMwwxBJsrnrt/r4YZtvcK7cAKqgphQlpqFRcu/Ward4P3DAK
 vYGg79EiZtDSLE8eKzg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c1a9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MBQc39Y7Z1S76KaSq8cA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 1F0eIRPuTnwBAvHZq0ZhjF_QNjYUFVf2
X-Proofpoint-ORIG-GUID: 1F0eIRPuTnwBAvHZq0ZhjF_QNjYUFVf2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Wed, Dec 16, 2026 at 11:42=E2=80=AFPM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> > On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qua=
lcomm.com> wrote:
> >> Ulf Hansson (2):
> >>   driver core: Fix race between sync_list flush and driver cleanup
>
> I think this patch intermediately introduces a potential UAF in
> device_links_driver_cleanup() because it introduces a path that can reach=
 the
> dangling entry fixed by the subsequent patch below, which seems a bit
> unfortunate.
>
> >>   driver core: Fix use-after-free for devs in the deferred_sync list
>
> That said, it appears to me that simply flipping the order of the two pat=
ches
> does the trick.
>
> In fact, this seems even cleaner since we now introduce the helper straig=
ht away
> and simply reuse it in the subsequent patch.
>
> > Danilo, would it be possible to pick this for v7.5? There is no need
> > to queue this for fixes for v7.4 in my opinion.
>
> I applied it with the order flipped, please let me know if there are any
> concerns with this.

Makes sense to me, thanks for helping out!

Kind regards
Uffe
