Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840358;
	b=gW84PV09PACbcOEL8ZOEHcuyDn8QaDCZ73frz62CPDdEwDSK61WRHPXWuEggj3EVZ6Rb
	 gZfrXyindI3tJZAmAuvfaleHuGE3VxVtr/sfTrTAsThp33Xyge3MT32dpJc2WaGSS8Ijx
	 XcJwGvyoDpqeFn1ZY+pzx0jUMDBdRs8sdgdQqDsBoOPRySY6GJZ132x6205CHSfcm0uB1
	 +5yYH9KkvGG64u9o7+Yx90xZtgC/gWuh7pkxneCZ6usJZu75ocA8cjGOcXvKZMYC2XF/h
	 Juv8Jy1bxyKi0nYBJScERl3Ofh9otyNMVYYmhPBzb/etItzrtEWX6msKiznDr0of2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k0cUPsEk2ePAnhMaRUd2d680WD5UYaP7fpwNPy48p1w=;
	b=yXaKm0P0CCoKlWpNiZljYHfV8vRkSdfWYkEr0XNWgSaVALMZjuNac3U53Q1oQWZiGFAg
	 7fMPaTRZbeVGZlCF9smxDOKfH3oxf/OrLFUqEEH3dzfvAuXC5DhI/5PRR3+KgAUjm/PAT
	 olqdh0Qz4ne6YNXBbxDkSp0Odb1Ym7HdIH9d2LgKkDrMk9k6jliXhemIHMtVG8r9ANAlx
	 BN+WSDenwM6FGZkfQ2FZG6vBQZBPK5BgbzILfvJIkUgT8UMI+ANsA66Kd0BWdKpZbGCHw
	 gU4sWTE8cEcZEsp4wkotqVnijJ1QnFIGExClY2U2LCh95ZrNz3Q8WQ/Ulj8JM5zA1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlAmtBQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlghC7DI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC438606A32A
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 18:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC438606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlAmtBQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlghC7DI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee9r31658948
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 18:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k0cUPsEk2ePAnhMaRUd2d680
	WD5UYaP7fpwNPy48p1w=; b=dlAmtBQwy46fjhulFqxFr6MZwNQVtreN8zD/ikJ0
	8eAcWoh25kAUPF5y9PAblCWUcmAWKOMnvLREezFDH9vz0H598m5FfaoVQxXBFtJf
	Ck7/JP8JCDdZb0azKaofIwi6igBTnq/KitmxN4zuIiJYTrB1mfgmm5MAu17Z2ur3
	1U5iceajtvWjtxw/5DBhtGz5MwNxujk6b+0gKUP/xz27AU9uYfJwoje6PIQ4t2NB
	aWlOPm4jH4eyJ71Vhz1nW2hbQgWShReVb+E0DaAtsKdJulFbzXkELtExvDKAJcD+
	1/hcszVPrpCt3my4KZSbk1ClUAIxq4QzROYt58XZ5fA6Yg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv97t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 18:19:15 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso77894137.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840355; x=1797445155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k0cUPsEk2ePAnhMaRUd2d680WD5UYaP7fpwNPy48p1w=;
        b=hlghC7DIJTwMwvQ8imvrZyvXzKbtCFDzy3Yo6Y8rei9k4C6FeISZ1c85wdZunZh9+/
         Q9oeph5zRv6UrUIU0cD1bkCZp7X5VsPLtLKAyzGczYWKhHi4gCGtEaSFutWALsJ7wRk6
         k9cMDTG2EMJZU2RjXr+W3VPhtGWTXlWOTwu9ZoCUZHLArB5DZ+HN9seVDqK7h03iwF4W
         0VfYH9I7zWZdzjokd1u9QAoqw2jO9E+OaxSbIwtNdR0djGgnj+xsGx2NwuwMzB2NFUt3
         a+wKXdhxRpvhChQ2wUj/8k8pugk04wTNJIaOA4kfaJMDeeaWWnc2XZsU5R33KvVopVuE
         BbxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840355; x=1797445155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k0cUPsEk2ePAnhMaRUd2d680WD5UYaP7fpwNPy48p1w=;
        b=WW7fHqi0xFFtv/QLJuLqAur6udGoDzY1gnLs7Jp/xyOddGmOQcyW3ynOGMoTDh5csS
         sE+KUcadZQif4Jj2fYVkIURL0a7OryTRBdOvk/V3lvPgn3mbN7pxNfLGOq/uAYZ/OE+1
         G4ppP8Ozpdty48gxbYg4aUrzP0bZyal2K/fBYo6iKbwpa0VAed4SaCCK6Rt/OxzOTWLd
         +w2dPYSeYZQI2xZjhbH9RKu9txxrhAv9BpieZoSj84y75US1PWbuuGGf/mWY3B1hqDzu
         wGACEGNy0m5OUJp8gdFhSsXDyrE9jGns9/1Id2Io2Z/r8gx3jIW50AQjOkfgTiKi/+Pw
         FQRg==
X-Forwarded-Encrypted: i=1; AL+hErFRCe94uSBmIO0/9/47YEMNxsaPzhI9N6229GYfYmpnrasUVNyWOduNKtiyYfTPbB3axH8fXXQsfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9R3v1OdtDMKUJTj8hT6u09mUmtc/DZ+19J65H5+nEK6ysG9L3
	cCIWzIfh2FL1lSJFh1e/AGfnXRSPhuzzwCwXUYrsnOofcZEWQ67vOva67n9mdBul8lGgJCEW3d5
	255Bz7uiR1TkGBFmUe3r0FsHPnDTJ4a/VObsk//hxjPwrELwM6IFfNIMFkvJBcA==
X-Gm-Gg: AZFdTZcOaC+SOEDErIg5aJ9WSEyrY5d4f4CdIBHKXlRfhUdESvOIXOyJUoAba8xpjZw
	il0Bid51sF9d8mQexO8+s/JeaWCzscwkwUTW89RlWvJqNpw19p/+CpQcIE7tEvbi9uRPSPChatA
	QBymJTPaboGMZpjzEustWIlfOinSxK8gyzm6Llfkw84mnlxZi1WO1H5QJpQxcBbJTeet6YqEy4c
	D26AWgmnVBoCTRlPmacb7y7GQpRxTGS7ySMfDGfoYNPf1icOv248BtfN/D8/7VPcnji/Tzcjely
	VctVWZ2Muk25mrWYwu5f2T1KPHD7XCwBtWYOyZmTuSM1freW2BVOqt6ScMyOny8bIAaycwyesTk
	iCkDSTUjoh1BLvmWr0byCE2yxdPHqqfQI2B1oghJCwgZnrCEQ34Jso+XujcTRLIuLGPKP
X-Received: by 2002:a05:6102:2c0d:b0:7c8:78bd:fd7a with SMTP id ada2fe7eead31-7db5ba1d218mr113606137.25.1796840354867;
        Wed, 09 Dec 2026 10:19:14 -0800 (PST)
X-Received: by 2002:a05:6102:2c0d:b0:7c8:78bd:fd7a with SMTP id ada2fe7eead31-7db5ba1d218mr113601137.25.1796840354359;
        Wed, 09 Dec 2026 10:19:14 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm1209045f8f.23.2026.12.09.10.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:19:13 -0800 (PST)
Date: Wed, 9 Dec 2026 19:19:11 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Amit Kucheria <amit.kucheria@linaro.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] thermal/drivers/amlogic: Disable the sensor after the
 zone is gone
Message-ID: <axmbn7_dPOfSiR7Y@mai.linaro.org>
References: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfXwB0fY46wf+OY
 coROo/k3eQV1N4Axr+heXU5962AaiI+mxrgEuV6x0YsK4JFOcVSo7okb1efa025ZqTwtvauqLH6
 j+qYPvpelSTUcHXqzFdosEFmnpK178M=
X-Proofpoint-ORIG-GUID: x0Xh9yCOMV6eP1g_9aKmzCEaqVteYCu-
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b199ba3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EGp-5bohxnGQSSY2OukA:9
 a=CjuIK1q_8ugA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: x0Xh9yCOMV6eP1g_9aKmzCEaqVteYCu-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfXxre+ZLhg3CZ+
 X+EoUneVKq2MnGu+qLScfM3fZko9IHq9UVkL7rj9Ye6kdIUx4CdW30zAWFl2wbt1oJaaXf1gmaN
 juwBegCiKyb7fXYaoHo539c9pm3k6q/5uaUZbMMQWv7g9hraJ39csC7V7n/7tS3IaV6cOGVUQIl
 f71GbQbWz3sCxFw/uxpDD6arJv16jtC4TRONfHx3iPHcSCp/qjtJvRZGMdleIuPX2FlH2c4ExRl
 x/P+gfzcMuEEaWB6kJiOuJn/m2+iYhEyUVSCdxzFOHVf6E+qrxXVbhDg35ixfVLiq3A4gS7OT0u
 2DG4cLvE3CkbXO1RNtkFUw71ZbOUbaLsJ4PrODbcGyPMSAA9WmQ3HFKh0XXPmv08LZfNbj4VohP
 h90nZgUttgBADfyIu98BS0ALl8xfUXERzGgLeoBfujIy4j4f5hR3EMALLAyv5lL1EhuJCSoCGmo
 08agtbJavJ7CSi1P2gw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090068

On Sun, Nov 29, 2026 at 11:31:09AM +0400, Arina Kharlamova wrote:
> The thermal zone is registered with devm_thermal_of_zone_register(),
> so it is unregistered only after amlogic_thermal_remove() has run. The
> remove callback disables the sensor and its clocks, and until the
> devres release a polling or sysfs temperature read accesses the sensor
> registers with the clocks off.
> 
> Enable the sensor before the zone is registered and disable it from a
> devm action, so that the zone is unregistered first. This also means
> the first temperature read at registration sees an enabled sensor.
> 
> Fixes: 421eda108e6c ("thermal: amlogic: Add thermal driver to support G12 SoCs")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---

Applied, thanks
