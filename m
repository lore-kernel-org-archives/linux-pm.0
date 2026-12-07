Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656643;
	b=lGgYG2dEy2zkyirtJFzSffZJFQaIA07NWgiNBxE7LuAziI8dFaWcxBbKS91OkAQ30QAu
	 KCriuv1sipGoSWaorO6tg75JO6jnuDQ98uvWqzyxvAhe+2Kf8EjzNsH8NbVXnJOQE6XkW
	 6MR1DlF3SCxPDFXJKhyOcryiqahpIMO1A6ioTW1z698OpdwzshtJmANIQpAIKXr/LToub
	 CwHT1L4eda13ZX8k3N8MBwEV73tbM/MoGGUeTYttxQ8osKiXABCeKbH6ZHbw9cGloAF3d
	 txzieXOxy/klIKBH1I0OE8TYOlFbln+PnuJop1WmZiyajl+9nqMPeDqyQ5H8fxcwmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
	b=bPGQxvqARCnwXOn6H9DtfBu5KhqAWboMRVNPFjML5RzkqSfJIqdxBhsbzuN7tvv5AqTG
	 TkFlaackSTucvfj5PMGBZjBS7qy/VO9Nh/y8YSgLzQoG9OZ7C/4zvYe3C+R0shFp38GIF
	 SGf0F6zTgsdnneSK5qslQ5zB7bHi+6YY2ZubrjV6R7ELw6j2pC5x5FQEKyhWbGQAJmwvr
	 EhpNOVXlCdj6cBtXpnWlSnvUjDFfEK+QAdi3MS9sWLRMGDPAUO2QcfWgU3XwInyMQjcNA
	 gyH1qXhIFF6LGGzLd4Wo7SSRl6nrtKTk/4F7l7KkAZfp5vNE6bTGz2ItJYyyAPC6Qhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89800606A6A5
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89800606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CdNsD3642066
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 15:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=; b=oFqDeXQKj3ESdfLV
	vu47IMBMb5Dpx2qwYyt7B/+1gqGyBl5nc/CuCm1L5ttFN9V9vlRClY3cjzEshcYZ
	JqdJQWYCuO1YycI16Bc1Qq59G1F+T03MYDgxgdDTAbkd39L9h7cVtXZP61MZGAZy
	mChi+ixrngI82RQ+eHo8su1tn2Z5uNwm/799PFw3l6rHANpNEeYQXxIptyHoGnor
	tP+tz8TRNytk/kbjb+MJP0wUI4D4Us6FXJbd+oPx0oihcWFPy6YzlOlYsb8qaR73
	yQxH3w6cOBxYo3p8+3d+2wFRxkovbURPJjUIiNK3CIpTR1YziNDLidkDw7Moo4bF
	7AnFOg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8m9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so325186137.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 07:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656639; x=1797261439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=Iynlv+5x0DcUGe/ilOJf0Zm8JwmBDJ+89/rh3UAp4ISPjjrm9ahy5PoFCdHYuoS6Vr
         J7AruKe8MZkEVGBIVLQwPxBsBKNrHKtP1vHNdRIQT94rYEXANKr7Iak1D6cyKSWU/ZeA
         bF6rdjjYm0qi6dhos/Zm3Yx/uaxVdtRUCHr6tkPqcljw9ffn+/NDUwXjc/IAEtYHMWD4
         PQJ2x/hOVkm/oD4l61JhgpodNV34lMxZ2FQ74SEfXMm7//l4FxvJXY0y9RXpEnGqZNr8
         E9GHyeUBSL1FUh/0Bu4gFa8m12A8/ORk9VvfcCIbOQRm5J92PEVW9UcylNlqmArU+ie8
         ZVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656639; x=1797261439;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=En2jKWEAWNuBaKK8dri9WA0l3yRkYveijonOiP9irVyhRda7g3uEfi7al2BstFnX0e
         apjNSl4kpHam6kIK0rrux5cba1HUS6TF4+nNNuLrx7LqmzQn3LdLQRcCMklHO+oPm9F1
         qGpBYnBX272yRYKnOc4dbc0xt5Hi+u/nmDZIRPFqsBPDLJN5xGyZZOJeRDe5l92eKQRt
         /pwuscZcAd3hE67lUIE7PkKO7u+UTThk4JO/X+zUSoSaR5oFLcLsKJ6iKFwBk1o2U5jH
         H5esQxP9RkwMKkd1oLPiQERRz3dTXegf3/VDLj4AQNdUUh8sTbGITJ1ZkCXCh28pXZwA
         UD1Q==
X-Forwarded-Encrypted: i=1; AL+hErHcfeJdOz/2BKFGiOjOFh46V1I93OXiB5VutyLAS/IOllsXw/0KBWkFGomKFmAa22dbFBD7UgPkOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfxLRaz4q7WHMJlgIrstSATsA01bLBn4Y7ezzmFKuFlc0kigEJ
	YEorpWlqAcYkipeRXMiWJmgu6sA2No5pUsO9LUju0Hn2V8rtR8Kwqpndsd2N1NjeHr4cZJCZG/z
	QMoHHQJzlvKaWBckY1EKCokifAk86tqaMTMV389efbyPS9DEQgo2dGnlLxXsuYw==
X-Gm-Gg: AZFdTZf464IUyns66ny0PaebUAM4EmhR8uh/TLWyejFtwY4enFHm/RARsMLeWZhLP02
	wbKdP33B4zhYw8lTZaBT1AivBi7gRbfhbGxpezLnbNTodiNRUqXp1QIl1l5KXNe4MC3IND4QZ0l
	pKvKslk/l2KRCWCvJjJtAen0vJgaWWwAwErA8kYCqxDR9/ac//BRDfXLLn1hLxMrEjP+S/yInP3
	3sINWvnUH4SgPKZYXtXxWJG2xZg00EKV3nq0u+1s+NZyrBADkSDlAzbYRWo3BFTNiv4Gyeb5hs3
	iKjNgFB7nFeuQWSBQGUSAWxy6S7Ie7CDN6kNFYUCTiIrSIJea3QbsWCdDVYO8o44UqEScXrS6g+
	jlCpiVBaKHSbdmNSAq+X73hlYcVQNZ79R9mz5kCPytio1EzTaH1QwNIcUxm0lijJDMIW+pooikF
	ZLExoEiqs46tWCKn9YRAbNGTb3NGgZy1M2gZCTOZzPAECVkEyruSLX+0E7iN/LQg==
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081507137.23.1796656639515;
        Mon, 07 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081475137.23.1796656638987;
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm23394091f8f.46.2026.12.07.07.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: (subset) [PATCH v2 0/2] iio: adc: rzt2h: Make POWER_SEQUENCING dependency optional
Date: Mon,  7 Dec 2026 16:17:15 +0100
Message-ID: <179665663201.71065.13161175594880949024.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126081155.501493-1-wenst@chromium.org>
References: <20261126081155.501493-1-wenst@chromium.org>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 8pHn9w6DgxJKbUHu2OgTH5kCJzg70T9a
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16ce00 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=YwRHuolzgfY85gwJZ54A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX2nWd/aTBULms
 H6a++kr80GMpWA9/t4S1HfFmOTgQhAd5qfMHtmFpvqgNfga4QKjXfRS5Ig+Pl9o7SUgs1/FilRm
 7mHPSjg0Zs+9BWV9nMGNWh3kyKK6ZxzhPJaTmRfia4Le8rfsuTWzX7xVBO8GStqk5jtie8Bp95R
 6NO4inBS/Ko5veOXLte00hbXXg33lw8pBCAh/qS0UGRK6g9cEYeJnVJ1IJevZalWysgONJkyv6f
 Vsgr6COYHlUD75SpktIObgeNUMaxbnoLTsapvBHbOnR8rXVlgP8din0Nn+wH9zAs2u5TijLViEX
 T6RA8D3xukQFB5hVOi2w8WwN1spQ+fV41NDED3H3RKdJ/65NBqa2ntaCEQNa+0bbNJgubNV6OxL
 6j+19fLcGHsBzqx84UD00cGb5/+q6Yd+OkUOCFRfxhluALTMQ00S+D91Mq/tqNypadVEFfKvesL
 TaXno9MDshUEnc/htjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX6gVDqOMEYQal
 qgMBJo6FXxl1yqTkQqJtUYSx1MgiJ4kcaxQ2XkSIdHrTi7SLHxiLXg0C347QnImu+qQdO9ZuLWd
 YXaCiOMbOoqcJyTSjk5Yt4+c9iWDv5k=
X-Proofpoint-GUID: 8pHn9w6DgxJKbUHu2OgTH5kCJzg70T9a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050


On Thu, 26 Nov 2026 16:11:52 +0800, Chen-Yu Tsai wrote:
> This is v2 of making the POWER_SEQUENCING dependency for RZT2H_ADC optional.
> 
> Changes since v1:
> - Added blank lines before return statements in patch 1 (Bartosz)
> - Collected Biju's Reviewed-by tag on patch 1
> - Link to v1:
>   https://lore.kernel.org/all/20261123113755.3033436-1-wenst@chromium.org/
> 
> [...]

Applied, thanks!

[1/2] power: sequencing: Allow desc=NULL in enable/disable stub functions
      https://git.kernel.org/brgl/c/1c045db66390d675dc595e7ec725e1e7bb116d75

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
