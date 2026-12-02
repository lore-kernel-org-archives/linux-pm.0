Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194460;
	b=UwiKWyGSwRobDwW4m1QhgiMnVSQUe66H+onhCcG5RiuOilxKs7i1X8vATQjddA3qvWda
	 LUV0f9oiTPNKyVIyC7FM2tjRzqxp44Vlpngg1v7H0Dn4omYIYEXFzxKJasmZW/oaImZY+
	 SxVfLFysRgPjS9FNT5ANo4MbbmoOISl8eDHdK7LrjYBXgjK/q16yygr09p+H3nsjFRpw9
	 SwTuJUjLPUCOlffyo7tLhPOCMrKdW8LpnK7L7XuLC0Ax6rx83yndO8DtL8KXaBtuNswqn
	 4xIyiba37c0XmEwmBDW4dd0HLS4r+rB7iCxOJwMYgglO7dpXJbE02wAmz72WyTRq6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3vdvXOdbxnd6rbdW6VkhwCS9bVu0RIUk0ra/VBej49c=;
	b=JZDUxsgBgGsUWSxLzADY8QpcyKJEO3rvR19MKmPSrifT2fgvQsJMilollX03haSP+m8A
	 /CSxhHq8CxKRYFRbgzkOVunIqaoH9rEW+G+wexNUvfuOlDiMfQx1eSh5XIqIdUyB+DqdM
	 faQgiFnehlMN4gJyBCL+OJ1FQto1QZHx3LjgokUl6XuODY+2kaSlvlcqrsrYKvkfgQw05
	 sHebYfdJWn6OsZ98Iw2W7hK9ddB8xZCqnr0CpUejqvZ+PPsZDXCiAfnvHeUwfolRo/ICx
	 alqBtBdIRuMQFa4mlHeNzOaxOaJvfbjRbDOijy/mERydiLWlhDK12d2deWtqnAQR/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kdo+XeyJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAnW5hjc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF13606A336
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF13606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kdo+XeyJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAnW5hjc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAhs2383079
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3vdvXOdbxnd6rbdW6VkhwCS9bVu0RIUk0ra/VBej49c=; b=kdo+XeyJuHgJNdd/
	M4sV13c8DJZBMSfxia17i22YUUCjBu2iaI5MLXkhJ09qPDcRyblxcaBmKL3HVtXd
	dCRx2ENS6AW178OD2bRFVr/2n5XsGfJys7pjQis0vD15YJI1jX/Vvj8UnFBrlpHr
	mGesyQOaqwxj2sYFHSHOSbkyfE2SJGmEGlbFF6IsNa6ZtemQD4Ere5VjTqSKR1Xs
	NpUQ+gI6Uy0iV2FaLPT5Nd0LkwJc4H33gZswYLQFlt+nlztXTgqFUy8O9r4tfCVE
	5nlarQxNYpzn9yJ6O1KOa4ZHQgE+Q6w41o1G+rctG0bPXijMq47B9Ji63zRdR6xc
	ZNNybw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hxs9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:54:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso10925313a91.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796194457; x=1796799257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vdvXOdbxnd6rbdW6VkhwCS9bVu0RIUk0ra/VBej49c=;
        b=NAnW5hjcbtULnkNlBrIU5J8E+Zs1q5A3HRSwdCYPsTXeKkrliGtWZiNbf5/DgOfiZK
         zxCFCEi0sKoIfZjS7kgeG4sXBubcpryx6vLb48o7zMcic+tFvVL4Tt7OX3xtrBHfFzQH
         36xvKOl1Qj//vUL7rHlqNVTqpi/goO/tErPrprhFcTvrKWuUy3WskwhYKd9R9SVMpOcB
         cPWXRfy4wgfro9UMXcSFCrb/m3EpHOjdep+enLhTB5FIk/9p9hMLYicdpsa37OzmvHB4
         tWNdnacGDDPIOAPcSbRDMdGpw7AlV/4PqEzisAtJw53TwwgVLrgqj5w1yKQrIb54HcqC
         3xug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194457; x=1796799257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vdvXOdbxnd6rbdW6VkhwCS9bVu0RIUk0ra/VBej49c=;
        b=wwlDuPeXu5BN5LikNs/zMEO8AzhKqJLa5tnoEF03PsXhNcb5lboEtI8r674XGOgBvB
         Z0JRfFePKIBOWwVY/PUsdFDNsGGhkIEDTioLdC8QdSsyGXK+7atdj5hX0PItLMg7Aajk
         8+nq02bi8us9Q7snXWNME+sGxSLVJWR8g9CUsq2uNfj8ONKaG4g1M10uz+lERJhTvzsM
         tbyxFWK6yJUgL6yy4IG8HOZkDqfnxY5RFjqhUS7aYJczwPkljB1CBYuULnOBFxIskLXF
         cBXQjOmpip1pTI8rYMouG0yuq+bPZABE1H7yZcQscFk1IjZARC6stogfgD8IgMVpEaFd
         /smw==
X-Gm-Message-State: APuU4Z8Etw9tv5f4P6mKDag5LS6OPry6q5B0IoyHFvyK5UIYjaYtth1c
	Y7vpMqCFOSA01O/9inmvi8gPHLd0GMKK0yunR9gHmIepycGtjpEAO3HIT4WzboGkOPg8qSb76pM
	RQ2QGs3v/xwJzjL84KnEsZv0ldg3coYdFsDD9hrtCb7SzU+pO+HYM6b27L8X61w==
X-Gm-Gg: AZFdTZeZS302KUpN/PtZt5W49U6uTKScagDz8n8jaIfBeDnyETH8zuW1Wy9ndVEnf4s
	iftY00gPkwrI5vDRtE4bs42lBVjaTeNfs5KNEd+9LT6pQYOFmPWq4ML4Tn+I7navtUTBYuD/P3I
	sDJYaV8V6ZyLlIXi7aUwmRlL21sfTqc+L1eVPx5DR9BR84GOpoHXPSdY+XfIy1Y3SXeg9zJg5iX
	1LXEBjO+D7zVMIBExq5TRrdrE7S6TIO8sxji+tsmpOV6YA5fONBeCSWg48V2CJiVUpyyhJckw1g
	NAP5x8z9ikn7DlgF3MyFoA4n/M8VuuwDwMVXc2htP2JGZRYp4e2hBOI23RnpMbBe6HiiD9Lh00z
	s4iDNGAlRzonPeqw51iviuWCDP+ODpp+DST8CZ3/fZpXwmdqQ1f415r/+HxwD68t+xcTjXLH8bH
	ewkJ1X22jC0Yx/KCahkuhWB/Gr5aCXTgRLlp2UMw+a/Ifj
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr38501212a91.11.1796194457406;
        Tue, 01 Dec 2026 22:54:17 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr38501197a91.11.1796194456854;
        Tue, 01 Dec 2026 22:54:16 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm60574851a91.9.2026.12.01.22.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:54:16 -0800 (PST)
Message-ID: <3e112b82-0b41-4dac-b7fb-1d1d3b3e1530@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:54:09 +0800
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
Subject: Re: [PATCH 1/1] rust: cpufreq: Add Send bound for Driver::PData
To: Priya Bala Govindasamy <pgovind2@uci.edu>, rafael@kernel.org,
        viresh.kumar@linaro.org, ojeda@kernel.org, boqun@kernel.org,
        gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
        a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
        dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
        acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, sboyd@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu,
        zhiyunq@cs.ucr.edu, dzueck@uci.edu,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <cover.1796073594.git.pgovind2@uci.edu>
 <10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc09a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=FiFC5igW_geTAkXv-EcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfXwZZNcv696lsq
 BPPb+QGxrkfham7DfbhdfvJSQLRCdji5+A1kk4VBxd9/k+FWaWYYN/UjO0ItV1vmcHJDuBp+C8A
 jp4Dc5LmoOR6rAbtoehW5P1EWpa3pmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfX6UuEYaedqO1C
 pofWuv+z/gheoSToLeTNRvpLWncwSAu9v15X4ywVQok9BkOtnSYkLQuR96kUW2KoseshhvHrNAH
 06ZwxWOHpO6TpI3aBIeetwkyZvYN5AX/99qTyyGlvIVM6U1hTM1EmHiMe+CxGTsGZMKCG+YOFi8
 WEh2gLqVhVEy2RSEfHDCcCZLe7cibyE9sth0SaIMp7WU1EHMwnENx+luANOX2ly46bWpO5OjYm/
 VAJL5DsrGtnHOdWxiXVNEftpcQaEdEFrNFWPZA/9Dr0WLcuvbV67UoM7W29R6d+grqAYR3S/78j
 hDQEP/HIlJV7Pjiucab+w9Ov2Nac9rfi35yeqRWQj57Z5V0yV/g0W+qv5z43uuKVfC4n3UlCSSZ
 JCMAkITh5YeqycDdLjJiP4reUJROrmGAl7i9QODm8rjWx2/iomE1WjfxVJwSNrlMV2I3Y5t35io
 DmHtu0PIXqbKSh8wxNg==
X-Proofpoint-ORIG-GUID: EdRjMg80dtaIUEtrHG9jEBWGdQC3slEY
X-Proofpoint-GUID: EdRjMg80dtaIUEtrHG9jEBWGdQC3slEY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020027

Hello,

On 12/2/2026 8:28 AM, Priya Bala Govindasamy wrote:
> `Driver::PData` is required to implement `ForeignOwnable`, but
> currently is not required to implement `Send`. The init callback
> transfers it to the C cpufreq policy, and the exit callback later
> recovers it and passes it to `Driver::exit`. These callbacks may
> be executed on different threads. Therefore, `PData`, a type which
> may not implement `Send` could be accessed from a different thread.

I think Send alone isn't enough; PData also needs Sync.

Sashiko also reported the same issue:

https://sashiko.dev/#/patchset/cover.1796073594.git.pgovind2%40uci.edu

Please take a look.

> 
> This is a soundness issue and no known failure is currently
> triggered by any in-tree users.
> 
> Fix this by requiring that `Driver::PData` implement `Send`. Additionally,
> for rcpufreq_dt, remove the unused `CpumaskVar`, implement `Send` for
> `FreqTable`, and use `KBox<CPUFreqDTDevice>` instead of
> `Arc<CPUFreqDTDevice>` for its `Driver::PData` type. `Arc<T>` is `Send`
> only if `T: Send + Sync` but `KBox` requires only `T: Send`.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
> ---
> This issue was detected by FerroLens, an LLM-assisted analysis tool.
> 
>   drivers/cpufreq/rcpufreq_dt.rs |  7 ++-----
>   rust/kernel/cpufreq.rs         | 10 +++++++---
>   rust/kernel/opp.rs             |  5 +++++
>   3 files changed, 14 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b7a1e7..ae36140bff15 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -19,7 +19,6 @@
>       platform, //
>       prelude::*,
>       str::CString,
> -    sync::Arc,
>   };
>   
>   /// Finds exact supply name from the OF node.
> @@ -45,7 +44,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
>   struct CPUFreqDTDevice {
>       opp_table: opp::Table,
>       freq_table: opp::FreqTable,
> -    _mask: CpumaskVar,
>       _token: Option<opp::ConfigToken>,
>       _clk: Clk,
>   }
> @@ -62,7 +60,7 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>       const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK | cpufreq::flags::IS_COOLING_DEV;
>       const BOOST_ENABLED: bool = true;
>   
> -    type PData = Arc<CPUFreqDTDevice>;
> +    type PData = KBox<CPUFreqDTDevice>;
>   
>       fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>           let cpu = policy.cpu();
> @@ -142,11 +140,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>   
>           mask.copy(policy.cpus());
>   
> -        Ok(Arc::new(
> +        Ok(KBox::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> -                _mask: mask,
>                   _token: token,
>                   _clk: clk,
>               },
> diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> index f31671129c98..811dbc4ebbd8 100644
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -746,9 +746,13 @@ pub trait Driver {
>   
>       /// Policy specific data.
>       ///
> -    /// Require that `PData` implements `ForeignOwnable`. We guarantee to never move the underlying
> -    /// wrapped data structure.
> -    type PData: ForeignOwnable;
> +    /// Require that `PData` implements `ForeignOwnable` so that ownership can be transferred
> +    /// to the C `cpufreq_policy`.
> +    /// Require that `PData` implements `Send` because policy teardown may recover and drop
> +    /// it on a different thread from the one that initialized it.
> +    /// We guarantee to never move the underlying wrapped data structure while it is owned
> +    /// by the C `cpufreq_policy`.
> +    type PData: ForeignOwnable + Send;
>   
>       /// Driver's `init` callback.
>       fn init(policy: &mut Policy) -> Result<Self::PData>;
> diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
> index 62e44676125d..8fbdbcf857da 100644
> --- a/rust/kernel/opp.rs
> +++ b/rust/kernel/opp.rs
> @@ -35,6 +35,11 @@ pub struct FreqTable {
>           ptr: *mut bindings::cpufreq_frequency_table,
>       }
>   
> +    // SAFETY: `FreqTable` owns the allocation referenced by `ptr`. The allocation
> +    // may be freed from any thread.
> +    // `dev` is an `ARef<Device>`, which is `Send`.
> +    unsafe impl Send for FreqTable {}
> +
>       impl FreqTable {
>           /// Creates a new instance of [`FreqTable`] from [`Table`].
>           pub(crate) fn new(table: &Table) -> Result<Self> {


-- 
Thx and BRs,
Zhongqiu Han
