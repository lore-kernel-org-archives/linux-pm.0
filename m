Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626146;
	b=5MR/Qv1woUxpF8mcX4LxDUXLb3IfdbkLxIb63YMs53cjpoz/xb//B3PgHGzFCtcxVolk
	 pCK+VWtdBzBNNDmgr3BG/7R83UgZdAzaXW00dVbOeZk+rp7vLHCDuhxBu+nykpkmWxVyj
	 w8lRE4S/5jlBu6Eajn3dIuIoKA24uEK7cDISpM31eyFNLwPd6fR5nuyQQQZf/P6Lm+sGQ
	 X6ZELR9Dax+RnU1bXx9WJa/MInCDANwI88iNWb39rhLrO6PVKEUGKYBek90iigdwlE75J
	 kLjNjTB5q8cESoNshB5WsF4DEmQY+IDQ68plhvBQjsRLb+0KPzpTRtMhGXQPhxWq6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
	b=jNbWe2El/s9jPPqDllIhSVpvTHivYpLfknaRmdcBL3w7spxbUolC531C/uLIWDdydvWM
	 4i1CbtryU9hT9PopokRUiexbaKpFzTrNeBihfDxBc5L+osjGLPkd/i2HTeWZwQAtgiefV
	 HOENXpojxjkNxpXKPYWrM9MwfmiahfoLphW/8otogr117lRwynB3elL/EvZ4dNgTnXrue
	 8GvvieJ03Sk1kO7HBQV1p/VltMoxIBFgu3n3dU/ZVndVyz/5BJ8QKzJq7ZIl1bnCp9HPR
	 m4B8QD+QZ6SfwlMvomacdTPIbIoCw80jjuhSup/xSWa94IRtmAK6aFnv4GHVfSInLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TYwabdyP;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9F5606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 06:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TYwabdyP
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so4859384eec.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 22:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796626145; x=1797230945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
        b=TYwabdyPa41h8ia2Vf0CzlQddjZlohYmlwA3SjIcwyyl5GaWts5uAw2KpLwUrvQMCU
         qGs+GhyVd88q+vx3WbTpJLzQNUIXC5s3yrmgy2ZuCBIoJBo4Qbjf6ASqNVBh2bE+ajM5
         4HxHURjT9k4dHWe2nm6CgO2suEIV0E5bJo5OSmS1VD329K7FlBAjwaJB6XJfbR5k9DIP
         VWdWzGt7+N9+z2nOsv4OnHqLLOI4kXm2+o3sFNNDvkoD0BCK0V9CDC89zzVgyIVk3xu7
         teJMWKlnDJh3vSI+lNRpoEfs2avq06Zggd9nUpVYpq4LnYNigcSP6uNpE+gbVRmDD/PZ
         e/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626145; x=1797230945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
        b=1UQn8D+vrrNwyTlk+BqRgyHSNEyqbgns85MV2enSiFrt2nOcywmHPEwBLi2b9p0QI5
         c5iPLsgvgupTAErjx+kugSBSTiuZYAnmoOmg3CjwKpkC/mwfKeMnGYpjyfn4hoV7HlGv
         KiCWQgVZLU07KPKwdYjLUOVDe48vOjYreBqDmtA2vn/WD4XT9IuUOFlOQHwrN5/c9ByL
         IKWjfob/1uVbdLnic3lOiXngMwJrpfM4ojsPIz4zu6k09bbwNV+liAKnl770UrEfSul6
         90RgW6kbLIe+KU7BfW6DcWF/9dnqullMGE6d884nqh1PNHBYKNa7ri711+Pl0ZDO3Ule
         iN0w==
X-Forwarded-Encrypted: i=1; AL+hErEN46C3yusXrq/Bk8l0n3VUdXNI4ES/DwGnQuKnDzWxfExOL3IpqcLTrpxTJttaXXuUqavV+T0Taw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVxkNP98bfL+eCdn0oJ/ysswKmUn5HKYuUlfBjgYqpXc8GcRq3
	WVlV0PfHXNKEd5gAR9nehJ5r8xiSCHa/Zl4CSqV8saom/GkZQ2akdTPzzUREJZm/DRE=
X-Gm-Gg: AZFdTZekEETDzq9FtEBss2C5AR8Bnk6QKy02zxg0ZMNrE0M/LLeZjS87Psab0oNRIMZ
	rHh3YiLNHjRdU3HAth10kkUkfPSHlGucVWSFDtZ+OQ1I5UKq8bjFOQoCYnS4OfG5X8RQlu53PrQ
	flwR+TTz8A0bcplAuP0LfFXUfVkLt5JBv8XDlh5O4lNk1H+jubR3lPNy31++To4Z8uaclqn6NaL
	iH6OvC642ujHa6fUA/41ZP10zxTvq3LhHNKPNtSJehYLXhqNJVCesUb87KR0DzEzdPokb3M+P4E
	J8UciTriJoRnCKtmOP7iJl/kOXEj3mUTEMsw8f6O3OEZXUVesLxQk8jDQOhGRj28hWsCZKzkRwa
	iNSI9GjTs0g09rjhYeSd1xsCt3edCR4yEQYoHeg9wMQSWkoEktRm8Ia0n3Dk6XkZu6ULvU6xOkI
	U+3Ugrkek7Oqnl4iPf0njw/Etb14i9aBNHmnoNh/hm9qN3iVSGntiYW73u26jLwyX6q3bc9b0M0
	0UV6D1LtSmQjK7AskzJMSNJsCkq+P9ipOkI35ASzQyqbpqZpnHIpE/ful77rCFsZL0nCBQJMO0k
	oE+84vZWjBY95CVVcaTU9RDF2x3g
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id 5a478bee46e88-38752139bf8mr12310135eec.9.1796626145207;
        Sun, 06 Dec 2026 22:49:05 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm64464919eec.18.2026.12.06.22.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:49:04 -0800 (PST)
Date: Mon, 7 Dec 2026 12:19:02 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org,
	daniel.almeida@collabora.com, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com,
	sboyd@kernel.org, zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
Message-ID: <axZW3ovpIXECygX4@vireshk-B250M-D3H>
References: <20261204010823.10596-1-pgovind2@uci.edu>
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
In-Reply-To: <20261204010823.10596-1-pgovind2@uci.edu>

On 04-12-26, 01:08, Priya Bala Govindasamy wrote:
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
> ---
> This issue was detected by FerroLens, an LLM-assisted analysis tool.
> 
> Changes since v1:
>  - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
>  - Implement `Sync` for `FreqTable`.
> 
> Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/
> 
>  drivers/cpufreq/rcpufreq_dt.rs |  2 --
>  rust/kernel/cpufreq.rs         | 10 +++++++---
>  rust/kernel/opp.rs             |  9 +++++++++
>  3 files changed, 16 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b7a1e7..0479f6d3ade7 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
>  struct CPUFreqDTDevice {
>      opp_table: opp::Table,
>      freq_table: opp::FreqTable,
> -    _mask: CpumaskVar,
>      _token: Option<opp::ConfigToken>,
>      _clk: Clk,
>  }
> @@ -146,7 +145,6 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>              CPUFreqDTDevice {
>                  opp_table,
>                  freq_table,
> -                _mask: mask,
>                  _token: token,
>                  _clk: clk,
>              },

Can this be done in a separate patch ?

-- 
viresh
