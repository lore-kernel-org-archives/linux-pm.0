Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922308;
	b=xJlGw/nKB2vGv7JDj31P9bgsDKuNBifK6a0tirsdOJM7T4ohlKlA1MW+INU4OGXVDLNi
	 2mbHv6leNtWbApbZgc7AXtqizB4JQIAbLAEgdHlmH9edP9oQVa+tdacgfkMp7vhO29srB
	 T87rnVm5IHIn5XFqZu/l2dL1ARbKB6dGy0oTOHv0GHrJhBMw9CW7XiYcGUNsOXP/LCQga
	 GDKWuDlDVoOnvgm3aRuXyQH5+3CMY/vzDhJPMzYfEi39zzDs8j8aOVEFrgcYFwuhrNLY3
	 peANygTw6S5ndOauDSosgR+HT+ni140i0BdnQswGCM/Dz3tRs4qpOzXwhUHie9INDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5aJXw29dapNS2t6j2b6CCJCnvIFAOeLZ4DK0kyAY4k0=;
	b=CJpfXKXksXPyQUASD/jy8PUnRGfncmD8dNedcMASr8IlkBJ+N71nTsxHHbCD8TGgHUy/
	 C/mdoJvWnEnojj0cTTNLijEXPOW2JlIiC+1hwHpPMHnYDnMQ0G0V1xXbQtGYT1d1VGU3A
	 vZJnejB3KBH6ScBbe2VQSRySXkHDD4O0MdF44gF45stTFN9UBznL9k+b1Hl/C1oiQ8KKt
	 YGa0kl+Du30EjljIP5uZJ+GB1tQFV33ERu4UZ5CZwlG2lUMkzq5tJQ28cvv63BbLsDKU1
	 ZivZJLYrIIp1uG2hndsjsANnDQiIPxLSzOMsbFa/H6lVXakft07C0jAZ05iZXCxNpXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0glhFkI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkBEAHqx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ECB606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1ECB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0glhFkI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkBEAHqx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD0sbJ3177869
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:05:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aJXw29dapNS2t6j2b6CCJCnvIFAOeLZ4DK0kyAY4k0=; b=K0glhFkIq2ma3o0G
	Um88YhPsMXZBZfo8zmTIOQqT/XtCnZYyNO6PV3TK4/Ph0WaRc1Wma73fnidYEkwr
	jGYxIDxby8NxsLIFUOcobDTdM0H7KYsyMJp8CH+sgXkVhlGY9LgHoS1iHqhPCEel
	gh+5BaNyhEsj17UG2bJnhDvSnnYnW5sNv54QF0IgNtLZtbz75hLnBMRwfCC25YUB
	NhnFmQsoWmEzm3tp2IoL6r7go7Cy7q9OuizqOiElVtVFyqtbadwnu43S0GG9Jdup
	ldRo91weuXqOfXIJVzvGr71dezyRugDK9ZOb+B6g1OS7QaJBY7r8M6NlBXIXW1B4
	wT8qdQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8jgnk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:05:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a0f72bb8easo131717241.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 09:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796922306; x=1797527106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aJXw29dapNS2t6j2b6CCJCnvIFAOeLZ4DK0kyAY4k0=;
        b=SkBEAHqxHRoRf7wl32X7Gpb9mLKJLT13CROYQMsetjM2w43rmybBqLVT2IZFjTFCZ4
         qSDpEwA4OOTQVRlxlItYTM1rK/RAPLphB5mMNFiK2Xz+/Ii6qYrNKlgKMVxlLz1DkmFc
         64cWw+pAnGHnkGgEbXCCFY3veNKsdQOj7sRieutQvwzN9Fk+YH0pM88fxaSuauvptzrv
         nE7nCxF0ZewFOf16wdzm2DQjlRsKxvOQaY4BGWBlpxkWQ/Cp9ILINxdKaqdqdUK9yATo
         9APs0D+IkEJ9zZsXyVAKspqV3bPYmu7Ia07OdBiq17+Y4Mr/JBkjYm04no3VEcdQPrjn
         lQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922306; x=1797527106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aJXw29dapNS2t6j2b6CCJCnvIFAOeLZ4DK0kyAY4k0=;
        b=xVpqo80VqFpziZdPGV/in9HYw1oToTwl4kgoFF0T61gdz/xZiDv7dYqS42ZZpz6OVe
         2EjxgGdTaGKETzXvq1hgYXjfmHbKELN992m5hZ0W6mgJWjo9GmEWSCeCB7fQ5xrjxDU/
         7iPFGLPgu5pwR5v7i+sM7iaZt7EC0Eg5A3D74sf6vmJJQGA/P9D8VR+GKN1AS3QnGpq1
         zl8SaPtTKobH34CT5OTdNMjFV1a8Ko7upXaC19XorOgf4T42TyphqasItlvT8KuVNZLR
         Ol3tjFxZNSPlkSo9k2pdU/nVFdZWNjHUYDBDfX8hkF81PC2OZDcJE4OQgCBMFoAJW4Oq
         o5rg==
X-Forwarded-Encrypted: i=1; AL+hErGQAaWqIcNSCxxDnlV7lok5ZOXYrDwxjPkFkbYJhqI7GY6dmWCT4tZei96CoJdIycoUO9sCHo+xdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXCBvyAyDXMR4fdLwmFfGHvcorocEnenBUeH0cP1tv5NQPzDO+
	oUknmESyRNGGh4JZ5yRZYZzJRhL3faZsTFUrKT/8xAyOiJ86xQ6Aoj5HvOTdNjhhml3ypbeyvQz
	z+B0GvJSUgPwdhJeu0lbOzWpDm0Zue9gIVbTmBMbSfOBfntTEIUc14jycWlGeuw==
X-Gm-Gg: AZFdTZdWOd/tEEwqlZzU05V3xe6BIbGOW59h49gvxcPXQX5iJMoLt6ljcEBPbw5Lx4m
	KspKMZJ/Ne8cZeW9GURCUSmv2pi/MHjsqgKtC3ThCstc/Qkx99QQtnNDgbQijwB31W4rn0Zj0uN
	GT5NrdOdNTFvyalO9Fm71j8/nNDqdvnCjQV1G6gfaxdLa4Wj4kRZkXbI0mr1/M3PtshJb392HSn
	5E8QxDGxSuI5SikHp6UZFNU/u7Rk0zPJrHkiKsB7CS/L4ZJNpFWcE4D8HvCSsOpks+mkQKdd+Zx
	AgJvheO2koOMYLHu1/MEHL1UtxTbuq+CLZq6jMgRVVCQ+b5otVLoFZmwZwVSKiNsFWSwfuQYvPR
	X4gBm4tzLKqlKsGG2bo6lkAgExgErwhciRh0VkIEGxTtWs/ekvCIdWbbZdoazUO0VwC7D/oOYYV
	alBouYBSBp82+tKhrTG+PEXqnthgx9ngZKgl0=
X-Received: by 2002:a05:6102:1610:b0:7a7:19aa:f0d0 with SMTP id ada2fe7eead31-7db48f35e98mr3846372137.29.1796922305509;
        Thu, 10 Dec 2026 09:05:05 -0800 (PST)
X-Received: by 2002:a05:6102:1610:b0:7a7:19aa:f0d0 with SMTP id ada2fe7eead31-7db48f35e98mr3846274137.29.1796922304820;
        Thu, 10 Dec 2026 09:05:04 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7? ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc26f4b195sm2347775e9.3.2026.12.10.09.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:05:04 -0800 (PST)
Message-ID: <c6e34416-73f0-4f21-a64a-46de38bd90c5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:05:03 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [thermal: thermal/linux-next] PM: runtime: Add memory barrier
 before reading last_busy
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-pm@vger.kernel.org,
        daniel.lezcano@kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Brian Norris <briannorris@chromium.org>, Ulf Hansson <ulfh@kernel.org>,
        Lukasz Luba <lukasz.luba@arm.com>
References: <14142601.uLZWGnKmhe@rafael.j.wysocki>
 <179690393688.2286038.933890931959819301.tip-bot2@tip-bot2>
 <CAJZ5v0gEso86hG0nHDG6jOt8DzmfL_zc7yuoDLi5t25s+6XerQ@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAJZ5v0gEso86hG0nHDG6jOt8DzmfL_zc7yuoDLi5t25s+6XerQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1adbc2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=OSQ9T0duXxCoTlHvhcYA:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: d3RWPVtTOvSRNox2zoT20Qqkzx23vkQx
X-Proofpoint-ORIG-GUID: d3RWPVtTOvSRNox2zoT20Qqkzx23vkQx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX+7/UV9nhl0vH
 5jkJtwlpPXvTqtaNsIAzOyMSSo9IyXAiONsp6VDIi+NzRatlcfC3zyJZsxZ1/pbO1FjWXsKTrQm
 ba3K3cpq/KEG6EAByc1Uxyx/faEWeqwABQoSQycQ2qNCJexaZdZi+BGAMxNVnlt6ETx/e3NQtAi
 wTnDhDHsvG/mKl8G/EBofCEu4hz2XDKbVqAemdc4ELBNNCCNq9hs48vLHdVH3CX15fnVme1gThF
 PwRsvnpgdxVw7XB5GVA513ZUoM0caQkatB1y5igTkkiL5T9OjLYG6amE6ttoUVQt9q86GAYC+qO
 wereqeU6duFTbmMnfMAHRDaew+3VXPDs7hwDJUNQytpjSoQkTCv3QCBBCAG7F0w4QExG2zSr3Qi
 swJycrqowCtA8USDsRdOE0tGtloTafxnsvuqal04McScDb7PRYapPK7ZWHLO+FSjzuYnv6OEda/
 kGHcO+qQwoY0HQpBkOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX8+8bNci9NdH7
 UrTJSp2rD2hwIoxisjjPx2hhfI1afflZtyBV8epsFIIMmVfeMQcfw/y6SE5uYdud2jZJu8r6cf0
 4ASuoPbqvkInq7+gemy7FGFW62FAeZk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067


Hi Rafael,

On 12/10/26 17:38, Rafael J. Wysocki (Intel) wrote:
> Daniel,
> 
> Why is thermal-bot sending out messages for all of these commits
> present in my linux-next branch?
> 
> Is that because you have merged my linux-next branch into your
> linux-next branch?
> 
> I hope you realize that my linux-next branch is going to be re-merged
> and the material sent in my pull requests will be still merged
> differently?

Yes, you are correct.

I'll ask Thomas to disable the bot

Sorry for the noise
