Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389889;
	b=Zz3XRefSpPomiVUO7SSsQVSZrOwMBgVwK3BAg+1CD0Za5mplYfnkzELGB7RHxKK3Cph/
	 5bz+/lZA4fzg4FforyZXe8k2pJWb0eX5171lNyLZNQcdMKFJrYWZ0+GmX3EN3yU6dtlUW
	 77l3CCuJiEE7QaIdruFiPEigKAu4Rp/tx5KBeruHG68kdfRtLsMPGL5tnnJS/YMi5RL30
	 pafETXQySe2fm1iUzSfkOvbb4NIG8LsgPu5mqgbKT/BHH06ckwzAG1E7vdPlQJGFRS6dv
	 /wFffBol/QlrNN71gPKzUk+vUToj6CC7DpMikIO8CBzWh673ot9CqI6Rjc0zjUMHPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
	b=FnISfL6DbyQCW90+NW/e1ftOy/3sM2lRX97X1IalU6XDvOdIx6UnUSUAptffVsSXwiMe
	 lzES81PNX6sCGC9XErvqRLTuBZiCqK4blIOVmjLs+hvznlS8CiO2AbDb1JYXMdx/gO+N/
	 23AS1blZrT5ulg0MDQnbhsOfFdxf8HMxxDelscLk604gj4Q6z9nsZAEU6BVM9IYUeyK8i
	 zZTVbESmxduptmJTwor2SSWpErfnAhq/3BbvktLDvrowtXLDPa4ABQwQ8ZNAykO6enqN1
	 4Q1Tp844lyrmteEzIm7B8eVQYvAsxGu4Ly9hjCuiCrULkAhEQW+D2vp1JjouA6sdSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grBxEVJl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaniupK1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767A5606A32F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 13:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grBxEVJl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaniupK1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIfH22471656
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 13:11:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=; b=grBxEVJlIdJoIKxI
	oIjTawiNfZToBJxCl5fHQFGZdLRzQt+hFqoPhHkWzIqztRObra6eSmGTUBmii6t3
	pX14IBeIK0Kp+LH+PkKnpxBVDXd2ilJ+dn3t84cshY7Idb2T9GoLTRv4b0h7sF4i
	OEb/TtDRhYSJqYcIHpeA/xSYros9H1Aah17rcijjpko4iZklsMAeNcJ3GJIhv4TS
	7g965tTCMyfroeWB74fFNIYmmiCHi6HKml83d8pvH+dpcwCA610KEw1XE/ETS2pV
	DfRHhrDDpRmtKWiHhK/Q4i4voFY8V0e4L21zSzjsTe6TNinQ6plcWluu3Bwzgjl6
	oz1ksg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xse4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 13:11:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1117042a91.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 05:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796389886; x=1796994686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
        b=YaniupK1mYMwwjQtHBvsUef73avd4aGTx5vpBLlMdM0y244z43ZbT7LIgMtY37Ze4q
         NCPMlIJs5G+CTFSsg/NkXxUfeqKfxIUDmKxbcMn86aYX6lbYI5vOSrkLXYRObKfllAsh
         RaVb6e+7iJXEoVN4BPU82JsFeR4Dgq8jzw/nR5ppMmHVRRUQWpvS6l8CRPkqCVf4Rc73
         37xtysEr7fgrwLHX6cGoeKgkcGsVXM65s0anuGUXhlwUJkF4NfPosZOpe5jmquAgrnwe
         1AEecVpv+Xjj0/5PCmlNGRyAdjq123qB9oc7UJ+uyWuxGKRopxWi3SFlcKpp52PVb1LB
         3vyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389886; x=1796994686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
        b=bMyenNy83dyLQo/5XnO5qLbHQ/G+w9hOX3ldsTmE2S33Y53Emda+B3yr8kv3BJh35f
         EGMWWCr9wsWAwixTD2x4F17AhW8wWzGyONoWXxntS+0VWxaSZ1GINiH8OsohF22VFH65
         YfPej3XbKGHqN7T0v1WoB+tEIvRgU/LBJHwSjaPQV3u6YnxlLrbsg6u+Ydk03u6JOgqW
         OoaJUvoDB36UUCqNnSnF7Rwr0lJiN2i9pRRM/RoOXYPshiHSjexe0YEl8Qa0Rov3e2zC
         X4zjEtRC2Fnq3rkeK0bSMUP4TO8g3Z33/kugKkZq1xaF8ydUhH64U58M9T8PolHNlBBN
         aTZA==
X-Gm-Message-State: AB4q+uFPiyeDTw4e/690921tAretwcE9X+0db/7RE+HCbd4t+N+JZzzJ
	Lw1832cKE+19UQ724raGEql+UD4YKY97iAYThOFPCalyz53f8mc6Vmh0SdzxwMj6ksDb2H6Wktc
	Oc6ep0msMHFRIrgIevD5G2aJj73kgZ11PH7DsDvTChDn/K4j4VnuJY4vJO8c88Q==
X-Gm-Gg: AZFdTZdLu8aLham9KQaJCAG4riHMqyOZ98OMxg2LGTmjj1CHb/pGca5YAFyJPMTc4xu
	BqKuATnYS6Gw6O8sQ+Tyaj0IAsinIdR9INSjmlgn3deLmZPDJrQjvgcvi27mOVuX094caa8rcX/
	PXpr33uMyRvd6Zd8HjxnCadIYDpJXw1bUD7/5ILQiTQDBSs1YUYWHX6nkGUL+dCjydf5HyPbybX
	7znorZx3y4XL1SCkTvv1r76oObA2ywWbZygVWSJ/JuMMwcqfIFGkBKFlwJbfa+aOYlbWUr+8zBh
	4BtNaT1b3KVAwpOtyWz4n0IO/mPl+jHZ3wvQ5XwEE42jEhSRuEqY7sB2pNvcKh6BEXS1kHGzAB1
	N2aLVEGSg3vNWiCDabK/A6FOKXQm9xYWFzs2UjCjHw7LPzumJSJHPaj4T+18jP/f/6+jw66EeEN
	grt0hhg3tZoSC/LcAA4VlCIqzbJoICByTcZS7f6AR5rHo=
X-Received: by 2002:a17:90b:5603:b0:3ac:80de:44e8 with SMTP id 98e67ed59e1d1-3b5e0684b5cmr1903004a91.43.1796389886087;
        Fri, 04 Dec 2026 05:11:26 -0800 (PST)
X-Received: by 2002:a17:90b:5603:b0:3ac:80de:44e8 with SMTP id 98e67ed59e1d1-3b5e0684b5cmr1902957a91.43.1796389885621;
        Fri, 04 Dec 2026 05:11:25 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm2795217a91.7.2026.12.04.05.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:11:25 -0800 (PST)
Message-ID: <e8a8f1b0-dc3b-4ec5-bf38-c65b0e79e8c7@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:11:17 +0800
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
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
To: Priya Bala Govindasamy <pgovind2@uci.edu>, rafael@kernel.org,
        viresh.kumar@linaro.org, ojeda@kernel.org, boqun@kernel.org,
        gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
        a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
        dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
        acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, sboyd@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu,
        zhiyunq@cs.ucr.edu, dzueck@uci.edu,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204010823.10596-1-pgovind2@uci.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204010823.10596-1-pgovind2@uci.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12bbff cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jhONT5jv93BO3eYAVi4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: pmUF7s3XwG-zcZjKFjBik_89Qbj2szno
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfXzQkUaAV0FMhc
 ILZQhR5SLs8a4n6V2rOu2BOityhm6Wnf/qDQvq7trWSnaviTdrrag6hS+KBHPev1axGTgZcJpdm
 UBQXwLOe0AJrzBgMNGBTinI+tB/rhoQtCi/fhUjHrhiO5RpJI3QKjVLZZe4pn5MZ7yKJMWslruL
 4MoXco/UIzyUm//I5vdgYaBMNBzeQOMA3lYWOI0SdgzZf5DPePQzF4tL/mzinWlgPI4CIeO6wrn
 d/rz6YVz+9+4nnyuxuu4fOZjRCPIEgpEFZjrlDFKLr+ZdNz4Bp/JnqKcxGlhxAPQld3O3vUL9ck
 CSgMdqtURGNxQGwcua4/dgNgeSRJ2FWQjXQNID7Klx0YBzO/y60j2YG5SB9v2I3Gh6UAAb8fk39
 +74synC5JIk5JgOJGqSI4Ay3E7J+GlgN+i+snBnVRXaUouJ5qc0VPUtrOesBJEjsnYLplgzw3VN
 td/ONphlh7wp+kfu3+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX0N4e34Y7wsno
 LToROxAystU0DRH9EsJ8NF1QuBRXlQ5MJxKPgHmPy7T3oyYKjZ0eUI6ct4zEl6OKBBdag3KMOxg
 o6/tcvsT2CadAev/H0SD8Xr8XCFBmNY=
X-Proofpoint-GUID: pmUF7s3XwG-zcZjKFjBik_89Qbj2szno
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040052

On 12/4/2026 9:08 AM, Priya Bala Govindasamy wrote:
> `Driver::PData` is required to implement `ForeignOwnable`, but
> currently is not required to implement `Send` and `Sync`. Driver
> callbacks can obtain shared references to `PData` via Policy::data()
> and these callbacks could occur concurrently on different threads.
> Additionally, `PData` can be moved across threads through `init_callback`
> and `exit_callback` which transfer ownership to and from the C cpufreq
> core. Therefore, `PData`, a type which may not implement `Send` or `Sync`,
> could be accessed from different threads.
> 
> This is a soundness issue and no known failure is currently
> triggered by any in-tree users.
> 
> Fix this by requiring that `Driver::PData` implement `Send` and `Sync`.
> Additionally, for rcpufreq_dt, remove the unused `CpumaskVar` and implement
> `Send` and `Sync` for `FreqTable`.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>



-- 
Thx and BRs,
Zhongqiu Han
