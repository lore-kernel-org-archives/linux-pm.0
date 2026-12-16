Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423705;
	b=eZ3F1yIjLpZyDJsWP62VX6A7YvwMqvJVOEXoH/gu8P6KhzfZocgvBk4zwM8ZM0l67z3R
	 rQrLH4GRUgX803u2rsloK7amRBoiBMqNwdep2ZdCq1B3jb03CtTfZ1Q/cSkUH/HYw49X7
	 uOsjF6EbcAnituKmOcTqA6ljJOSVrTKnZUEN+aRK6qsw67853gpMY8Iw4jZ+w+1/G2Ify
	 0/ntc0O2ic6qoGzGtlNAF3xN0oPiBTgoKKSIZGlHXRS0HB8wYakxVCUhnz0mAxQnPXA4B
	 X+AUKTWLIMWBRMeVMZj+5APS4aQt9vg1ojysUTsiLETIZRQdmG0byb2A1PN2ueckgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
	b=h61FDk6+bvBPMvGFz5ciMl0eEAWzZDx/tQ5koasBHluvJNUmjmY+IcF7We1DNfZYZryB
	 N+zdEXFRFsn5aa18PG4UVtMZZzosC0p9gpbnkG1FL2V1WlpDDjX3UoIw7DWCpbngvtJom
	 1xCRQlm7K49qOIVQOzcUjChwARaSPb2sT1+AELL0PoIcHNzVyAy98B2LR+4R8njDNRkLI
	 fn2bAZlSrYYmGekUwp1MlbJWCb1MQrCdhwgdXAF0QAOsxKlqD26OJqcJzObOt+lGDMRin
	 lqGqe2xtINPc+OFEuAyijLraxpUvHf6aAOZOHsVIAHhJKZldG3VKsy0i8R+qMfIGRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSs461xp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPMWbhbc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E17606A322
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSs461xp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPMWbhbc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3P61449670
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=; b=lSs461xpYepbD/cA
	kSmbOcfhzeJXRNm8pzr2xSYYSEJr8TLxOc8c//+1NKsnXq8r8wHvkCA6ZC1N7Zk+
	0qrcOn/zWCO1A9v2ggQhvl7fkna13TzWQngaxjCdJcP/ABFXHPCXUhimBxjglZ95
	vEz7uz37rmmPS8kjRsjFobGjUxHCzhVq0PMKStm0xSXJ5oSSgYJMmoQy86g+/7P6
	slnteD4DaItBj/RbtmizSiKBALy+ZuUjvSqyLuqHvWrqwQPHrMFp+yxyuU/XT6qt
	0D5Y0HzzfLyw7tfnffwGUwFuAeqeeoZAJSs6gMH/ez9UyS6Gx77oIuekcogVH4vY
	vUUwYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70a93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:21:43 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f533b196e9so2572515ad.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 04:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423702; x=1798028502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
        b=IPMWbhbcj3Y+D2YI1JCA6TJyRkSIQjUpVqkXvbtnsaGxtQxS9jlGko7moTiXMHxWTo
         ov8Lygc8Y9yWmQs7ZOE+AE8okR/2dqtvZD9N9xzvr6K5kvCGLJgYEK9VmoB9Poy3lFbb
         gc5Q0cqOoVTM8a9B+N8hxR25fGPOE4wuADQHwdv5JDL2+11vtSykan/kXO21LOHvFtsB
         FCjUICHiJdIcEpyZlXkemRO21k8Szur3rMQ+eYEZsaT+BhCfvYHcKuHKZXZeOzy/WNiH
         Ek8Z4yqJivX9I1VTxNO+8/WOSZ0zhmBpyiaZ3+RtSL8hts26xjcSmiloRBMHvzm/1wQt
         vX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423702; x=1798028502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
        b=UxRNqi0Eczgn20fLHpP+0pv0iqjTfvQWc48QZhjlcDYhh/NMYaIcomO4M5D+KUAk6Q
         swvCjiKAXyg6EUvEeIblMQhyylWRPpQB/zM66fQwL2qdlcnMZnmGy5fWrehD1BjbM4MT
         s36M4ZuDyZD+mkTht6I8BYZdGQcbuowPjMo+hm2qYqX/ENCei1xkCm+wxtlSwBQkPldx
         CP+nAxG+FMu6xdWY83LpAf6+1o40bdMXlQtSrAev43BJhstR33YwtyDQUn4stNyP/Oyp
         Li3c8mUsilCcBTe+3Z7t6njul+tG5k3us/27GHb+NU2TVCCdSuBkVbX7IqYqBj5Ab9p5
         43vA==
X-Forwarded-Encrypted: i=1; AL+hErGdymo+I/+hQoGBKi6jI2g6GbSvjv6/4dZbEV3gzAtg4tyt/vxUbvJmMb5sNkC5brMMtJb518Qt6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGspekN+cT/QL5oVemmYiej89G3IvMHWND8B5CEh/Vsiz6ZxN0d
	Ika+A6qDEJzFGXlkNt54kI7RcU0diZhJ3pJKzZd5XHXopMJwSXNBM0nRC93YUdLmzC2USKaEpXw
	kTvC6ziLIgG0+3kCfDyQ5OKUbvRk90hlX2zoo1uZvpsmmkFxXWs05lhkHRBEkznFNEoRPKA==
X-Gm-Gg: AZFdTZcZGK/zMWEFIybk0z9Y2kUdft8nFPuIKlO9SfimTp1GjaNqGQ0Sh0UTlneH9Jl
	JG1DHm1pZXzBVKaJQpEWajBwTiODsWmoWngOUJRGAIXFt8oMePruGaf+OqViZW6kFqtxAkb2e3T
	mm8fbGJtH8dD0IousdjxK3Y4yBEzkaKlnyn3CjlEg3Nsm+EYqvcgbaH/MuHWJgNwCzR6XpWRX6n
	9qRePt9r6JZymZX5hgIuB2/k/shD/FfsD9Eo5fSzNPF9FJIOmQAHJmReOB+jUUHwTj8mCE2F7u6
	FIEukXFO2vTCweKuVCBQzluQtISUiVvF1qaIhuEG8P1S/ADpo5982MNrAEd4R/rQvyzqi+tRuG5
	XeVGM8hP8Wrx6CSf+EHMoDZt6nKt1CgFRHe43J9k28sZd6mkhFSs1UaheLrqo8cWUGKjhHRNGa1
	poUXI/XI2jtDp7Y0OroF6iVQ2tQkaxfeQZhPws5cdRIH7V5d3TeX3+
X-Received: by 2002:a17:903:8d0:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f51ffb593dmr21565975ad.55.1797423702212;
        Wed, 16 Dec 2026 04:21:42 -0800 (PST)
X-Received: by 2002:a17:903:8d0:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f51ffb593dmr21565615ad.55.1797423701670;
        Wed, 16 Dec 2026 04:21:41 -0800 (PST)
Received: from [10.133.33.93] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm44589635ad.27.2026.12.16.04.21.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:41 -0800 (PST)
Message-ID: <ac663d5f-3b8d-4aac-b6cb-1fb9822e0b0d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:21:34 +0800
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
Subject: Re: [PATCH] rust: opp: hold the required device in ConfigToken to fix
 a use-after-free
To: jjuha@vt.edu, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
        Gary Guo <gary@garyguo.net>,
        =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>,
        Benno Lossin <lossin@kernel.org>,
        Andreas Hindborg <a.hindborg@kernel.org>,
        Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
        Danilo Krummrich <dakr@kernel.org>,
        Daniel Almeida <daniel.almeida@collabora.com>,
        Tamir Duberstein <tamird@kernel.org>,
        Alexandre Courbot
 <acourbot@nvidia.com>,
        =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
        linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX+nJVD8JnuZoL
 SPxayh0J+dV78LiJJtunuikxsWlQOtDPblgw71vZegZLVDj//Mwg90atrON1D/9/TnlTuT/Uhco
 frdGP6dLd9Kt0lP1LlaR2uja7nxe2MQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX40aiLCuSQw4I
 xFhm5uoQvz93QUIfMjzVkbIohuiUIAHJjYnmW8yVvQKDi42f9GpFjlknG5vE4aLzqKt7J8Sg1Uf
 AKlXeyw6qh8hVdEHClKgd6QMlp47BUEWWUqgkH7p9hz5LyqO5j6Ik+jVVeuaktixLAV5XcNryIZ
 4YgKfwDKtElumXKZTG9iungJFMmIFxzmssppCwLtZ0OB6ES81D20mlA+zuN1D90DWQgfsJSdEBZ
 8kv9GSZ5SPoOCnni7xEyir2LrMGHBswYVKLpEGv0ehDl0qV8gIN6haDecH9BkmCODCNHyJfxBXo
 +1qSKkVR93ixx08zIyChPRJA1Y53FvbHnYNx+VHJwO6tTCU0JAb+f0r0a6myyoYQccsM0Q5RxdT
 OLDLxKPdWJopcS+d4WeyXlgzVrPiF4z03RfJI3gU5owkfyljIgm3sPIlYWPhu7gnx1MHA0nf/Je
 yGXCr3J5d0Fgl42qEpw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228257 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=jbh8L8pIyXFoVKp9:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=j_V2uKRBNEfR3Sk1izoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 95meazdldmwEoiAJlA9HBee7hMtzFFEz
X-Proofpoint-GUID: 95meazdldmwEoiAJlA9HBee7hMtzFFEz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/15/2026 11:18 AM, Juha Jeon via B4 Relay wrote:
> From: Juha Jeon <jjuha@vt.edu>
> 
> Config::set() passes the raw pointer of the device stored by
> Config::set_required_dev() to dev_pm_opp_set_config() and then drops
> the Config, and with it the ARef it holds to that device. The OPP core
> takes no reference either: _opp_set_required_dev() stores the pointer
> in opp_table->required_devs[], and _set_required_opps() uses it on
> every OPP change until the configuration is cleared. If the required
> device is freed before that, the next OPP change reads freed memory.
> Safe Rust code can get there. So, the abstraction is unsound and the
> SAFETY comment on the dev_pm_opp_set_config() call is wrong for the
> required device.
> 
> Keep a clone of the ARef in ConfigToken. Fields are dropped after
> Drop::drop() returns, so the reference is released after
> dev_pm_opp_clear_config(). Update the SAFETY comment to match.
> 
> No in-tree driver calls set_required_dev() today. In a test, a module
> with no unsafe code calls set_opp() after the required device has been
> removed. On v7.4-rc5 (arm64 QEMU virt, KASAN), every iteration gave
> this report:
> 
>    BUG: KASAN: slab-use-after-free in dev_pm_domain_set_performance_state+0x3c/0x8c
>    Read of size 8
>    Call trace:
>     dev_pm_domain_set_performance_state
>     _set_opp
>     dev_pm_opp_set_opp
> 
> With this change, none did.
> 
> Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
> Signed-off-by: Juha Jeon <jjuha@vt.edu>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> The fix could instead go in the OPP core with get_device() in
> _opp_set_required_dev() and put_device() in _opp_put_required_dev().
> That would cover every user of required_dev, but the C users today
> (genpd and dev_pm_domain_attach_list()) clear the configuration before
> the required device goes away, so they do not need it. I can send the
> C version instead if you prefer it.

The Rust side seems more reasonable to me.

> 
> With either fix the removed device stays allocated until the
> configuration is cleared. genpd has taken it off the domain and set its
> pm_domain to NULL by then, so later OPP changes skip it.
> 
> ConfigToken does not hold the device passed to set() either. The OPP
> core keeps bare pointers to it in four places. The clocks named in the
> configuration and the table's own clock keep a pointer to its name,
> which clk_summary in debugfs prints. The table's interconnect paths
> keep the device, and interconnect_summary and the icc_set_bw
> tracepoints read its name. The tracepoints also read it when the paths
> are put as the table is freed, which can happen inside
> dev_pm_opp_clear_config(). The table's device list keeps the device
> until the table is freed, and debugfs reads it there when a table
> shared by several devices is released. So, a ConfigToken kept after its
> device is freed can lead to reads of freed memory, but only through
> debugfs or tracing. None of these is reproduced. C callers have the
> same rule. Holding a reference to the device in ConfigToken the same
> way as the required device would cover the usual case where only one
> device uses the table. I can send that as a separate patch.

Agreed, that is a separate issue. A separate patch sounds good.

> 
> Tested on v7.4-rc5 (arm64 QEMU virt, KASAN) with a test module that has
> no unsafe code and test-only scaffolding, a genpd provider without
> hardware and a bus whose unbind removes the required device. The
> control keeps its own reference to the required device. Each case ran
> 15 times, 2000 iterations per run. Iterations with a KASAN report, the
> same in every run:
> 
>      v7.4-rc5               test      2000
>      v7.4-rc5               control      0
>      v7.4-rc5 + this patch  test         0
>      v7.4-rc5 + this patch  control      0
> 
> rust/kernel/opp.rs and drivers/opp/core.c are the same in v7.4-rc7. The
> patch builds on v7.4-rc7 and applies to next-20261211. The test module
> is at https://github.com/jjuha0/rust-opp-required-dev-test/tree/v1.
> ---
>   rust/kernel/opp.rs | 17 +++++++++++++----
>   1 file changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
> index 62e44676125d..e49c820f92ee 100644
> --- a/rust/kernel/opp.rs
> +++ b/rust/kernel/opp.rs
> @@ -314,12 +314,17 @@ fn config_regulators(
>   ///
>   /// Returned by the OPP core when configuration is applied to a [`Device`]. The associated
>   /// configuration is automatically cleared when the token is dropped.
> -pub struct ConfigToken(i32);
> +pub struct ConfigToken {
> +    token: i32,
> +    // The OPP core keeps the required device's pointer until the configuration is cleared, and
> +    // takes no reference to it. Keep one here; it is dropped after `dev_pm_opp_clear_config`.
> +    _required_dev: Option<ARef<Device>>,
> +}
>   
>   impl Drop for ConfigToken {
>       fn drop(&mut self) {
>           // SAFETY: This is the same token value returned by the C code via `dev_pm_opp_set_config`.
> -        unsafe { bindings::dev_pm_opp_clear_config(self.0) };
> +        unsafe { bindings::dev_pm_opp_clear_config(self.token) };
>       }
>   }
>   
> @@ -492,10 +497,14 @@ pub fn set(self, dev: &Device) -> Result<ConfigToken> {
>   
>               // SAFETY: The requirements are satisfied by the existence of [`Device`] and its safety
>               // requirements. The OPP core guarantees not to access fields of [`Config`] after this
> -            // call and so we don't need to save a copy of them for future use.
> +            // call, except the required device, which it uses until the configuration is cleared.
> +            // The returned [`ConfigToken`] keeps a reference to it until then.
>               let ret = unsafe { bindings::dev_pm_opp_set_config(dev.as_raw(), &mut config) };
>   
> -            to_result(ret).map(|()| ConfigToken(ret))
> +            to_result(ret).map(|()| ConfigToken {
> +                token: ret,
> +                _required_dev: self.required_dev.as_ref().map(|(req, _)| req.clone()),
> +            })
>           };
>   
>           // Ensure the closure does not accidentally drop owned data; if violated, the compiler
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261215-opp-required-dev-8aec09d9850f
> 
> Best regards,
> --
> Juha Jeon <jjuha@vt.edu>
> 
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
