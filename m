Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823772;
	b=O0kqkrHl5tdrPjw3+Mq0Mh+78oRy+ciFlhxcwXNbNKjy/x3UYQT+5KxJue9bxzLoiAEI
	 77SaCVDX7KVHDx/TvxbG5H/uJ7lalPrxlC9fRd4b1pz299Fm82bIIuPay4faqx4aqknx2
	 5i6ZzmWRTN4eIp8vOcm6gJBuUS0tzhSygV0awkKAEAP+R8pxeOxp7NP/jOrqGTZDMOHN8
	 aV15c/HIIj52Aaagb+hfijAq+tO/TZHqf/wdOoOyg6uhMjVpCciATOQSwUmmlNG33YedL
	 YKkbSV3xnDq8jet8/YKAcOzwM7nmRQ1WC5F47Ml1cjgWz48VFeWGs5KdxPpSgk8FRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
	b=y4ndsRWshE3paRkv0yTrbjJw0/bg5tb3RfwxsVC2LKFerE8yMrsryahqsztdqptd4VZ2
	 gB3dzub2LHV7ts3sbZOVVLfqDRIg2JAFrTEShViSrhAvVB+IVBbmp3s7reprpAPIQKF4f
	 pwJzJkz1EAEQ2EVIxg03Gk7xnmZmnnrgQmEBRLTnqRqtvcyqbS8j9A8PfKYZ3XCCT61HR
	 NhaYzwK1+TzRa66IzwtbAFJ0RON5kzoSmWeHiBVNs+BnBYBJd52pREfldfqMxJourRCnR
	 QOx/lHnJmEyAiaC5OcdMv0JGNto8apAt973QkNrd7PYM1j1aPkdtFgLOlPGbzp7D/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A071C606A332
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 03:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A071C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v7AH3192888
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=; b=Lf1FEDj+2qclMp0K
	52KMLKXOCXR86swf+7ncyL+bts64ZYimfvAyd0NggIbB7HgC/36Ohci9RhhVmPU3
	YPB3XPh+lGMa8OAwg3rMUgC4Rn4EWpf0lSPFZkHY8gTFa2mhBxgEJjK/ABt4EEVH
	F7C4zab2kWHiw3CFbwJkh7dwSMlzmgHuB6h8Od+kf8/8+DbV5Ak/LieREztgtSd5
	QxKt8kzWUB8lMGbC9MkvpMKtJPEHYWr/nTwMiTTTdilMr0fYSqdOlDcaBwbnhrVV
	bX15vtshnCaHBQexjiBLyh7PjlpUD69eX2tfKRp0Sh5gX2vz5XQpRc4QPsS8Z2rf
	DaTg5g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nvum2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2893477a91.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 19:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823769; x=1798428569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=SNHB5FIl95b0dnIX+VlOUeTCokVqIcAMmAoqbCwPzTJCHXpPkCVMDcr4i7cehRPGNs
         Zu6YTT2tUxCGE8Mn7g80KhfpOLmfIDdPxBWmGsKVzpfNSYeGmmurhdTwsZxzEJi9GQra
         DiQ0EZY81XGNStENpndasgSesdCq4x8uBDneTLMepF2mNa7/x0tDcduYyxz8g1sAlJAS
         tr7RxiD43+K7EqK+O2Hyu/v2WRuMOorCF5V3jHOokTwFTj/hyPokOBxPS6cMbxqlNa/V
         AvtqRE8D2TEs+sxyNXzDkzbf8Ct8jnvaSyLBJpFT51eMQE0s6Ig7jpxK9+8jDCQQrWli
         j0/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823769; x=1798428569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=aynRorn+aemb/LZFB+/ViMubhnTVEPd/URXMBmqdtgrTWp6ENpsXX6oSQwSlMFlE0d
         dxadAiZdTo4hvQmd4Vuthh1u1wy+pf7AchbhotwGFiDBCLvgvm5J6MIte+YjCoF+PJwo
         valvEJAtjhplJa1KiPiGNP+9h3e/sCNbbm+EAJ23mE7Y4blkhqtJ21zTZhLtSO8Y8XQA
         mb9FnYjrz7DWMYdKjeM1W3Nlc8mXEUUOtSgE7WdeqOePbjWX677Tfnt/5e0o6KRG7ApL
         njUcJuUaM1GXjVfKX2pynkqQNh6fLListfSLlO0RIXPDfC+kVe4pYzKB98vWrYMxUi2u
         OgYg==
X-Forwarded-Encrypted: i=1; AL+hErGFEybWla/keuBk/NlWf79b5iYO4qax19pbYjiohSV0A299P9LeFV/Ih5MSzqEQDxuYwI5k1d/mVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmZBUj05Uh95y9wxX0bDbk0S1XQJaFV8sOdAL9R6JGExcrwAnW
	8URBUsa9YC10NDdqVJInwIFRj6esw9/KoKH7cDv71gQ6AiNg/KvP8xVSfa/bRThqIGyJ7zIstG5
	lLnllcSKAVeZ238Ld8VgHdGcbrg3TizBLpfQQq4/HDrIkILIL2YuQN8jsQ01gjQ==
X-Gm-Gg: AZFdTZceeKesD53JJhC/mjzclIYhSaY4Vf/19Htve5gPbsrYXfydyNQn4VUR2hjQwaN
	z4/o/PfmE1yk+DCanuofEWzliq4glLeWrYgxPm+6KZQvLpKEYAuhUl1Dixd/lYwZtnAc0jbc1Mw
	J4EMm1Xvmwgb1YH99qCEBYFhA1dp4CmHpkf+625dXHyrXg6bVL9zzqegqD7zybd4BWhu5gKPEtQ
	YBUBNvJAaO1T4OPVRGfu7iAbQu+gOzEaC2tQTQXBYpha0F+Gb8u24YSpJzNyt7PZrBw1tEkYdCc
	qluAtyaR77dyhzKH7JwBDkwFgUhAwI5I9IotCuBXgMYlOyLvLl5HMoha1Tz55yIxc79x7gxYrHP
	7UZV9Br7g/tHPNkCAxVfUHodSyoASQYiV465Bxvm/5bs/DdZwBdye9EbQgItIqSUuE4HcHp5WP3
	9Rh7KNZByZ5mY8ePMQlA==
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021512a91.16.1797823769371;
        Sun, 20 Dec 2026 19:29:29 -0800 (PST)
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021496a91.16.1797823768884;
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm1136009a91.3.2026.12.20.19.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Message-ID: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:59:21 +0530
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
        Lyude Paul <lyude.paul@maintainer.cc>,
        "Derek J. Clark" <derekjohn.clark@gmail.com>,
        Mark Pearson <mpearson-lenovo@squebb.ca>,
        Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b289d1a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=yoSAFr9Fk3RZ6z5cpnEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 0djYPKMGpZRu9QRpeHHSMjiTd9giUXx7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfXxCDoeEIatXCG
 t6TYwOku7T/wfziTXD6zxlNCUwKsgPYtL8HfqJ1iwPIbPKSTPblImPek5SVgnPc/MdHzeQPMv5J
 pUbBEs+YE3suMYhh/jIBybmiEX10f3dBek47UqqIyBp7ftXMuIDLWelAHJE5jwVMaOR04OSMWUM
 d3pbvlSz15lfkYZX31wtaDUS0JeaaCBr7U9WvE0/S6gOhs5wR0wW6QHqM9xKB5ps67sN5eZnpAY
 owXJwFuENK4AwqmfARNnZqMWN5bwDfsNz28Du1I2hRc26fnL4QcO5/KFCqZcR0fp/kqt7/jQRGa
 zAtXoxFDbyQszVJOUbqPW+p7GEGwfOC7mk+ZCsJJ3ZmypDp7IyNTviBCAYElgbPkSMVSqBViRlz
 6tJLfhQ7C8T2oHUoZOAo+Hfy56yF+d0gm7stpu+2/FDSPqXH1K5bOJd+LK8WVY6CQH442SXIisZ
 LsfpBZIyRRVVVrJ7spQ==
X-Proofpoint-ORIG-GUID: 0djYPKMGpZRu9QRpeHHSMjiTd9giUXx7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX96lhxdn4DasQ
 lbm3JK6jcOVaa2EOMp2ZRfEfDkzYFPk9TArOufiLu+meY6eJwuMSqoJ88PIO7icyXVZwwMDT0Mn
 zM9d8IeJB9vAWnXqN4Ge5H/6ULENmOU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210009



On 12/18/2026 11:07 PM, Ryan Brue wrote:
> Hi Krishna and Priyank,
>
> Thank you both for the reviews. Since you're suggesting different
> directions, I'm not sure which one to take. I'd like to hear the
> maintainers' preference before sending a v3.
>
> I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk for
> the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the port's
> Requester ID, and waits while PME Pending is set (bounded), and leaves any
> other PME to the PME driver. On my 16APH8 this does fix the problem, the
> dGPU stays in D3cold, including across s2idle. When the fixup runs, Root
> Status already reads 00030009 (the stale PME plus another one pending), and
> it clears both.
>
> Priyank's concerns about the quirk are fair. It would apply to every system
> with that Root Port, and it doesn't synchronize with data->lock. The port
> only uses its own Requester ID for its own PMEs, and it's resuming anyway.
> So on other systems, clearing one costs at most that wakeup's accounting.
> The race would have to have a real PME queued behind a stale one at the
> moment of resume, and that PME would only be delayed until the device sends
> it again.
If we do it on the PME driver, then you are adding this code for all the PCIe
vendors, if you find some problem in quirks logic try to fix that.
>
> The alternative is to fix it in the PME driver under data->lock and give
> anything other than the stale PME to the work item, as Priyank suggested.
> That's close to what v1 did, and covering the suspend interactions there (a
> runtime PM reference, flushing on system suspend) made it noticeably more
> complex.
>
> The alternative is to fix it in the PME driver under data->lock
>
> I'd like Bjorn and Rafael's input if possible. Would you prefer the quirk or
> a fix in the PME driver?
If this is generic problem it should be in the PME driver, but it is a problem
to your specific platform, so it should go to quirks only.

- Krishna Chaitanya.
>
> On the pme_poll: as Priyank said, it polls the PMCSR of the devices below
> the port, so it wouldn't clear Root Status.
what is stopping us to clear root status with the help of quirk
>
> Thanks for the probe() note Priyank, I'll fix it if the fix ends up in the
> PME driver.
>
> Best Regards,
> Ryan Brue

