Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840538;
	b=cu08zxqU2vWwJALb6RNQNr5XaKReeKE+wYkBw4v+CPM+2QYtVB02v4tPfyJJcafDepmU
	 uCCSl7o/Hvn+SMJznabSpIleZq3NGr1yXDW7x/axzzFohb/nPfTrhNzRHwErWBwe92SiM
	 40D42ekLF4l16MvcOyRqD6cct7aOHN/cEjT/B07Jx+wG5rScJLpKLmDDBMZI2ZHbEtEcE
	 u7vPlZC5QYHzCT6PuLWpjpmX4ani+U4NIF6pDo5FQoFnC1za/O6lgWIqTZFGepjJxisTH
	 tOPMLg4MmFmyaNKsFzOhULxEnejOpKUxMswRn44vG0PxmmXCQJ8ch4Qys+AmUSZc2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m52t9NnlveeJtxGjKLUQAzzaT8fo1ZQk/Bvm5hGUTwg=;
	b=d9Sgq4EBRVpZf85tBOCtpQ+RWOoTpt8RdneOhKPKjeNKqDE/HbQh/VUxsrt0xMjQjz7z
	 PvMfZv/jv3ROMVm5EtjX+rDZO80vbEB3+HTXT/nIAkDxc/xTfcua4Fzbi+oRdhUElp23B
	 jndL95Usn+EsBWekPXQ1CxAUvaChBCqe9OZQCYt6i3CwhPVfAoxW7ck8o6ZuPxVAyfz1T
	 3NLl+uxvFmBZOES3JN6S2k3rO6ErDNMcScrhP9eFieCn/MJbnaTtdbjgJeUl8wMObsNTh
	 RKpnM61+CQE8DJ7vilyarJp5JJMJVykWM4U3AoJVxglIooozxm3P09skq3uc25R5M/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PFT6Sp+f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CM1wpN81;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B901E606A31A
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 18:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B901E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PFT6Sp+f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CM1wpN81
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Gg2q31062773
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 18:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=m52t9NnlveeJtxGjKLUQAzza
	T8fo1ZQk/Bvm5hGUTwg=; b=PFT6Sp+fNk+Pw4+MU9zRqgUc6mDyy6Rcq+nfK0/z
	AlDwKKtyIIbNaRWujeAXhYRAXibFENLkVfCQdgOZFOlIr+Lo7AM6inVgrnO7fJov
	vgtqYEGW62nHvIUmZgQo9QWa2BcXh/ftl0qUW4D0RlyaRhavdiDHzdZfZfcymNpz
	5c4NFrgUKT0p8ZJfAE5HeAEcbQUrBKTRBgeNZ6uS+5naRkADA6nrQU4fsTd1VhMe
	uY/C7xfwXk/POZ9+FslwD7V3TWC9smU5uPxpT/SNAeRljetWmtojRT9fbeACfY4K
	g+9+F3B1H1hEbDc7nBncHgjzOqMgy7Ek3yTFE4bnZGhiLw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqt5tf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 18:22:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e498d47efso21431961cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840536; x=1797445336; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m52t9NnlveeJtxGjKLUQAzzaT8fo1ZQk/Bvm5hGUTwg=;
        b=CM1wpN811O0elBotd5uQgTJyXnLRMwbGWzM6Sqy5wgudWON7K/Ny3YA4HBFt0teGcY
         UMKLMqWhoOK+65iU2OVFF97xgWQvatOmhTDcjzTF7mvY+s0jsFpWOxug+SSimSLgNNH+
         g0YvANquWtTbGU4KKu1eblrF5GHc36ATPqet51p/SxnQMErvTL8JWct78gdEptW+7Uu4
         YSLQ5rUdf8zTzngnGaLrgZQ2Un0Uva8ONUCGc5MII+FbQFkOwOk5jzhAvb/J1ZdLNngw
         tfwU6yHSNMKlgu9g62ZotaLDdVQJLeH+ldrHU+NyiyPY7LPyBWHBZA7iP2gtytREqgib
         GiAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840536; x=1797445336;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m52t9NnlveeJtxGjKLUQAzzaT8fo1ZQk/Bvm5hGUTwg=;
        b=t47Abx8rgzMDkZmdHMSn69HEZwAnHn1l7qQrzUgKsSD0vX3Gv+LXa8FSEyShRT5DXm
         Q5ZB3MZmSb66Q0/5dVwCgT/L2K3VUT9zba55Aa2gev7ricd73vapY77czIt5kgKKc2Jf
         h97MfVSNiThT10ATVIFM9+/WPkLBLxuBappVAQmCbfY5GaSpQDptWwBtOAZLKfg8KpyJ
         Ua/zEj/T3MT0Bgxtf47BnG6TEoe4FDdu7mvML4w6BOXMfH+zG8GF6j3av1naIzFCH6B/
         F9RJlx6IY79PQt5pAXZSmGhrckFwFRXGD4YuLrHByFkLzAVEnSj0pRRstPRICTMNY/KP
         WfFQ==
X-Forwarded-Encrypted: i=1; AL+hErEheI8NuDlPxq+Dl6D8D6Z18cdEWAqClgUh6I497Yb9ORs4yHKfgmOSsemcfAIW4IzHv5XsTtoxJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuaMhJBQt/ETdqApmS+jokjdzeQ0tFxRw4Vp1cgETUKS40Vyup
	wgqdO/Ti7mDdA0OtiyCmVWFKyNQZKaDuYir1xyBYXQJ2sPY2iMqLBSFXhtZ4JAMQUTghyFjcRWc
	vWayPGW1Il6n1wYf4gGP2bq6Q+1qfOqYvuaIex/cyjABI0UYMMzA//pT9DnepTQ==
X-Gm-Gg: AZFdTZcEpsEpv6Rke+YV35N4H7wP059wYDboWiraZJCBArkPRj1CtmvLxTUEFGp5NxY
	3daLMTBBwmUBv+K8EOHYhVwigx4uJlsjpf5/tmaU1VLROfgQh5Ui5sWeeypd3mWR3JTg1v5fF9T
	JmxiE+PEs08oyV3L1vRdvxBqKpODVg3uFZpTQGqIzd/0V2EvUqmmQNjmRTgcQwugrDTsch6ysat
	L94+VO/UnjKr+GugxfxacNDWThasfH/7vya5oHVzjVwrZtz70lzN7jC+5RlJfa5sJWa3lzhHq29
	ETnPcM42mma0ydhNtrmh8mEvsP8J+zmEgkFMEWYPmYbJGisLjwTd3nagmXjcD5cu6IxXQbz+x7O
	GB29YTvxlchW1goala27cwwqrqefVUa4bfHC1Q8V+M0OUYsYDazr34gwewhG95S7jauOw
X-Received: by 2002:a05:622a:1f0e:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e7d8ca559mr50776831cf.4.1796840535619;
        Wed, 09 Dec 2026 10:22:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f0e:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e7d8ca559mr50776381cf.4.1796840535016;
        Wed, 09 Dec 2026 10:22:15 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19fe9f82sm5497475e9.12.2026.12.09.10.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:22:14 -0800 (PST)
Date: Wed, 9 Dec 2026 19:22:12 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Biju Das <biju.das.jz@bp.renesas.com>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        linux-pm@vger.kernel.org
Subject: Re: [PATCH v2] thermal/drivers/rzg2l: Release the TSU after the
 thermal zone is gone
Message-ID: <axmcVPuE-WvVV2Ed@mai.linaro.org>
References: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b199c58 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=eQhpb-jf2lorPiKF:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=Wbf5JI4BniaHpRA3yckA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX/5TpIijB0DJF
 ys9evEZcQE0P8RYhw1o7nWVyeEwyzdfFGfbXSd8oCgcKAuXn1OlRs6T3DvrJ1jz+VEhxpmNwc40
 R+CY14LCTbFsWftCJfB6cYI1x9j43+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX16kz1t2+YfC+
 /fesb8GZh3HpnPU9VKl2+H8i1GQ/cnl1OQIYnDud8B+scpzUUkVS4LnhPoRTPsHwaYBrh4vI7BI
 aO6NgiFUb/FxHZx31vZAOM00L19QLANvF7T3smwW59HUNWVIAToztKtAUGO+o50U7lflr9crJQv
 JyjiBjXXGdHGDjX7uqJUFKYDB87fpc49GKHPTF1pa5iLJVNQnrjBRbshmYi2JGojUXn+pM7Y3j3
 +WaEP87uUIKdSeSprCA4umOullJH1EmszPKoBAMRZy/BJofAE73TA6q3krJE7ThCQbaFHX3VpDW
 E/UqoQQAFcyvPgXqmnQYbqXOKTTk9N0z0e2HUtMBMzlsxm8pwocYgsWn/Ha6jX0ieNW4cW0qP1q
 f2b4ZWN8hm/DEC5kx/Wpiz6kLnZRAEUMiEZ/MO40pDKPPg3PgH1Z/ymEUhNRsn6etXXeVhm/16K
 P6X0nSt3z9aSO7E+csA==
X-Proofpoint-ORIG-GUID: 0t0Arenqiz_sZQ4FdMOh-zQnzd-m5-ez
X-Proofpoint-GUID: 0t0Arenqiz_sZQ4FdMOh-zQnzd-m5-ez
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090069

On Sun, Nov 29, 2026 at 03:28:46PM +0400, Arina Kharlamova wrote:
> The thermal zone is registered with devm_thermal_of_zone_register(),
> but remove() asserts the TSU reset, drops the runtime PM reference and
> disables runtime PM by hand. devres unregisters the zone only after
> remove() has returned, so in that window the polling work or a sysfs
> read can still call rzg2l_thermal_get_temp() and read TSU_SAD from a
> block held in reset. The probe error path does the same after the zone
> is registered.
> 
> Register the reset and runtime PM teardown as a devres action right
> after they are set up, so it runs after the zone is unregistered, and
> drop the manual calls from remove() and the error path.
> 
> Fixes: 673c68bd4839 ("thermal/drivers: Add TSU driver for RZ/G2L")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
> Changes in v2:
> - Use dev_err_probe() for the two error messages in probe (Biju Das)
> - Link to v1: https://patch.msgid.link/20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae
> ---

Applied, thanks
