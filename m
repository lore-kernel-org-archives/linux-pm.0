Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291072;
	b=2o95xO6EgtbnDE4bqvYDbdGF7yTY5fBl1gMB0wAAWMTxDjjdewp29TNEPnuI3Uiqhv/b
	 V9PeL/YB7d246wDVl4h7jB28zYI0XqX9exTD9eGLSRD2GNsaqG4xokkf0LtE4D6SZh01t
	 qwGo3wrVWKY3OQW33/wpEZRYGhkdRCPZ2uL4k3D7TcpAqTWirNjLdxUHH3Cao7Vsib3LI
	 0QkjeKooSv59FzMr0PuhaNL38vMfBDT1gY21EJzR0PwwL50mJQAkuMbWy7nzRKvKFNM6c
	 LWzOq16eO2H1ADQtVJlm+yI+5M3F8T/16jG2FLfkqZBPB4Q/veoprDAJEc2hXJZa6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
	b=QZTdie4rD9pihyGT5fhLLPyZAEGJr2DBacJ1Dm93pqwRqX/mtZ3QYtgGmuuE1LaTZqfi
	 oiHx7B28Xt0iC7Wr4Uq4r1Ej1UK7PcmDn3oy9XrbG9VFKLszjkB52qcoW20TARWePS0Dm
	 rWRdaeSThibEUUNRdUF4xRTz60Y+aJ7DQh/rtB9Oh9uecL9NuXIkyV+NyKPS63Im3J4rq
	 8i3BcBHnBzsuSsE2V7Aaclo0FGB2aQvhdYTFLypXuae+/qydMayvhYLDOVCRIruqldKpd
	 nfSs0Qql+4HubixMBQGTBWi7Klhdbe0Zl5mTknqsMS4MvxfYNyIDbVE25iyH6+5YJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QJ/qG5jX";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DDF606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 09:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ/qG5jX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k8PU3897306
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 09:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=; b=pHhbawU0OaPymZV6
	pvc+iOoJhxcsAM34JC1AHqLmbO4G18wLgy+ZwiCtpHWTPnDh40EKVTnqaU2yBSp5
	M2ogOCtkmduaCEXMbbQHBBbmDudy15E4LpjyZwkPbLHZPASqKA8bYNehjtTDUDw3
	tfnSdsf1dHma4uidS5AKLFVziUGk30Vob0exkpfO7pWHCRWk3q+xlLk46zLH8x2M
	vtU08ZEkwIftad3ZaexSrlNIUT0waA2hSwbnZ7O7cbHfIKXfOwz+oxQ+/Puz3xyM
	cPS+EqTFYo5z95pbfXz99fZClbO7jsNYmvbumVuGt+5OYycjnRsOF3+D63NLj8Uo
	MF2B+A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr7466x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 09:44:31 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso8389883a12.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291070; x=1796895870; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=QJ/qG5jXqzRJUw5SQU5+gk8Zr8Deu9KfX3qYUn8xn5dbcuMAPNmHmJ5sl7LGXCbcTI
         xwcneJagBBLE6Q2O++gXCTzZjCxTBVig1alh3SBJo7qCh/vAPszwqzrnXFouYF1lFoIj
         GXFFAARMfmcVvTZwMRXxFE6YhD3N6XCLHJfj4Yymsa1ffdKQtl8gMnr86js4ALWnJzYt
         aWWwCF7BWZFg7gf+G+RAbtr4QV2OoKdeq4JnLf6wFGqbDPFbOqBeW2PPDVarOo9OjaBz
         3BST2xVoUzlLOIIRSwoEDwPB/rw2w5fWdBsUtni+q/V7jtHO26cTHqX6KMNxodItNhmh
         rn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291070; x=1796895870;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=WmKlnaw8f3mw4gXzBUu9Wr1cp2HbuB7vb5hBpB3aChu7u9Q+hg9DulIzQec4pAm3Gk
         jqTFxmClqy2Bv4xXjcQOsbK6JnIJ8mhsPI2VGwxyVEN3XfgQBhLioZs0MAzq+z9uZZ6S
         wzXnFlWSHWHdFeG5s3tveSS749wD19B/EEcoiCBJbrqbSPtl/Bb7LEvckddywGoIUbKZ
         wo5enAVLWkoXEcRCJvpD3Dfhm53mxoQsSKosGVJ9AjCyAYuCsXyccOmDQcL45vROYAoW
         O+qn1xysfp3hUEJMh8VqxaBdLrFvtPRUii4hcNUukKqMkE430a72FrXfxOJFGp5FN6jR
         a+Pg==
X-Forwarded-Encrypted: i=1; AL+hErF7/tA5OR3aNm5B3IekdbCvgIwK/OOCW2QN9JDsgzK+4M2Ec5w7B0SphmwWk2d6ySUK9exix2usEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GZTB08CovXw0Wklmx/w2+2fOTQ42sCPEJKERVFuvw0KT799gr
	rfKt1t+cojYghygwIOmVxCfOOEIpwAWsFETOW7qX4ELIYjjcSVjtLi6FIzT79yLLC6uCKfj8x6X
	dNBLkYj44d3j6iC60OJYBITdsS6izaXhyiqUulDScakBt5xPRBBOqZqJ7MoCvCQ==
X-Gm-Gg: AZFdTZdOZxXhVuZ31g/7FZGE06v89dYmjitQ05BvvGYjdDHsvnRfR7QSMNNrczvgZrS
	tgn6wHVQ9lWBp7yg6kEOhhp8t1/JKdQMFr6rYBtqBiZjqcNBJcbDKwaNM/hZuZ1qv8xUzbW5Ox5
	EskkYp9ldDHG7YSqcX3pBustwlmMInXJVLco80XaI3nLmsWAoHzy4Jeao2+sG0m7MwCCtk1gs51
	2cxlDfd89Wp1nsB/lanJeQn07++sdzJ3ZW3dU0hrFlj+KizyWvb/JXrJn/Unqs4GfE+EasHnxWO
	T0MsVxBxsHCQo5m75GSnbrHvxLlDvyDgBqvozGn+9pf8mpMFVPt/GqloGoJ0Ivs4MTrWP3GSfy0
	N4g3/PtrEbKRRT428EKGwJ7zYWj6fEqRfbjkPpyasEt3wCN7vJ9XjTkqz9jLcy+k9EK0NJSQW5Q
	QKwZlG8K5lgTlaaWrSBZ54T1DQXaHh0/8exD1miNYmaS7wUlNVdn1C7uz+EVGqgQ==
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481406637.63.1796291070029;
        Thu, 03 Dec 2026 01:44:30 -0800 (PST)
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481383637.63.1796291069541;
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm23148884b3a.48.2026.12.03.01.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Date: Thu, 3 Dec 2026 15:14:23 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Jie Zhan <zhanjie9@hisilicon.com>,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        linux-pm@vger.kernel.org,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Oleg Keri <okerixx@gmail.com>, Pierre Gondois <pierre.gondois@arm.com>
Subject: Re: [PATCH v3 2/2] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <axE598OjK7S4C3r-@hu-anancv-blr.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
 <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <auhMD2-5FD4BqImG@vireshk-B250M-D3H>
 <avRiWsxCEAuBouBZ@hu-anancv-blr.qualcomm.com>
 <avwtsmp7Mqacbbtl@vireshk-B250M-D3H>
 <av2aFWw3kh11U68A@hu-anancv-blr.qualcomm.com>
 <av5_zDI4bg28H_6e@vireshk-B250M-D3H>
 <6d6a84bf-29bd-47c7-9243-ab0b9e2d7f32@arm.com>
 <awQT59OrWPyMzxtc@hu-anancv-blr.qualcomm.com>
 <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXyAq+3j07VbwJ
 B535X50DNjzwJj6gGHJMbF4u3nTkltY25MZZ09H97rGDrUxTM8rqy0Gw/wXlQpoKCvjOQhxBiPa
 4O20yG4dMwwmyrXLxKaFI6hdLYWjb2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXwz0KmhDvVn4Y
 QqNHFfX0IyW+67ZEleqC+2va5pXAOpSuX5s5a1/m/7Q6n/lhNqHtkOQ6qu3Z4NuSWNfNY48DDHv
 MWyn+t+GT1xWDr/o5d1CTwiWXxBPi4zan4Ga+JINmjI3av63c7YzhXF7QToVfF3VPJl5tmK2QMD
 ELy4b8m5SwUHqUjeJiijXZrX5MtY70+iYgbDn1wKTqRKsS2quxx80YRTUbZ5JDTrXk9J23bR1x4
 B6KiMTuImKZ4qBizvZq/v+bWRRwVUPQz/kQQMIrxuw2rLQ4GV8TPGd6UjHILUbfF0AiEGWn5zWh
 CJodf8yQMpLCJva11jjpVUmiM3Xbd1ooOw2kBOe89AvAaRW7hhDJQehM5oInKxPxbopArpGuwS2
 FeCFwqJu5punAQJ9eccs4DsIDGcqf0CaQb9XecMlueJ4CiCWolD/NI93/+ESLs59uVSZ6jFPkzc
 DAQBf7a+wKI2ySVZ2TQ==
X-Proofpoint-ORIG-GUID: tVbhrCPixKDO-ZkuY06DyAuAy4nXzYQL
X-Proofpoint-GUID: tVbhrCPixKDO-ZkuY06DyAuAy4nXzYQL
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1139ff cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=YeO3FH16Vq74731-bJ0A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Mon, Nov 23, 2026 at 05:31:56PM +0100, Pierre Gondois wrote:
[snip]
> > > B. The new CPPC spec [1]
> > > The nominal freq. will be writeable in the future, so some additional
> > > synchronization will be required.
> > > 
> > > ------------
> > > This patchset adds a cpuinfomax_base_freq field. Maybe we should also
> > > add a cpuinfo.max_boost_freq field to make it clearer when someone
> > > wants to get the max hardware freq. If we find a way to know when
> > > cpuinfo.max_boost_freq is a synthetic value, this would allow to
> > > solve [A].
> > The idea was exactly this when I went this route of calculating these
> > values separately. The previous revision was doing precisely this,
> > by adding a cpuinfo.max_table_freq field (fun fact, the initial name I
> > has was max_boost_freq itself, which I later changed to max_table_freq
> > because not everything is always boost capable :p). But the general
> > consensus was that, including the reviews from Rafael, we don't need a
> > new field added to track this value. And even for the max_base_freq
> > field the current revision is using, the general opinion seems to be
> > that we don't necessarily need such a field. Now, I am personally of the
> > opinion that adding these two fields (and calculating and storing them
> > once as you already mentioned) will make the calculations infinitely
> > simpler. What route should we really go?
> 
> I also agree, but also Rafael pointed out that this could work without
> new fields [1]. Maybe there will be new elements in this thread
> and the direction will change (or not).

What do you think, Rafael? Should we stick with not adding any new fields,
or does it make more sense to add them in light of the new discussions?

> [1] https://lore.kernel.org/all/CAJZ5v0i_QYa-LcrK1U1VZjZZiJ3d-9hPbMdBbaGoqMds0BAU6w@mail.gmail.com/
> 
> > 
> > > The new CPPC nominal freq. should always be lower than the initial
> > > ospm_nominal_freq field [1]. So an additional (struct freq_qos_request)
> > > for the nominal (i.e. max_base_freq) frequency might be nice to have
> > > aswell.
> > That sounds like a good enhancement, but I'd prefer to work on that later
> > once the current issues are solved, these are bugs causing some decent
> > damage afterall. But LMK if having that also is quite important at this
> > point.
> > 
> > > ------------
> > > Short summary:
> > > The patchset should fix the bugs, but IMO it is still not really clear
> > > which max freq. is stored cpuinfo.max_freq.
> > > I think we would benefit from also:
> > > - adding a cpuinfo.max_boost_freq
> > > - adding a (struct freq_qos_request) for the nominal freq.
> > > - use cpuinfo.max_[base|boost]_freq wherever needed, to simplify
> > >    the .set_boost() callbacks for instance.
> > > 
> > > but this might be out of scope if the goal is just to fix the bugs.
> > Thanks a lot for being detailed, Pierre. The direction I have taken for
> > this series is exactly this, sans the additional qos request for the max
> > base freq. As you have pointed out, the current goal is to get at least
> > the bugs fixed. So having the maintainers make a call on what is the
> > direction we want to take in general will be a lot of help. What do you
> > all think, Viresh, Rafael, and Pierre?

Best,
Ananthu
