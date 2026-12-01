Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110824;
	b=MW3nY6GZ0WODP6Xr+WVv2y3X3gXvbu8AV9tnHbY70bP738ZwdyCGQkH9S/4yF8jCYDTj
	 XCf6+jZRid6p+TmEbBUSDIZm5FvJkQN4+ZQOStiujB1qdmfBxMEJ5RjS8z8Vy72oV9GaE
	 sflG2a3Va1Ydy7AeSM9WKneTQ4Gz21+e9mF+l8ZtdmNlaQqBGCttEBJsadIlWuRgtMA5I
	 icA6uEEACkenJnZHI5dOqBSuPkGCJQCFtBV8nCzqxsjKJybAG0E3cVu+g2944soKCqE2X
	 VDnNz09GBWlLGC36URvOF7/cz8WLsYrVcSLeEqneaeYthy5OwMVar4Aumms/3i+iQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
	b=g2zS4+FoLaHjjCUX1spWS5Jkj7DRJuibXGzU+Sq+2l8dM1t5MvtbiZLWOBTCzv+kgoc7
	 /H+1YrgXOQmsa9bNzSjWy7w7paRXf/FPQAzfUCyHcaNAeBeuvH5QnbujXgVp+XkS140V4
	 jXHIC91qcW+WOB55AzRP642nQaX+HGsf9CL/Nj4F49AcDoZRhBY81StSklQrwIf4i4NEy
	 A9IDXgvBsMmhoP2mo19VZqiZ3Z8341ONgGtGGO54DizBrMizC/QagpBZHBrTivkHj965z
	 g6BMgkTb4sEmtKUuvwyokPrFCe462DhhJH8ZUJi91WyX+vjBcnj+FQ0iPmuKQk1y1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74A0606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso15761088eec.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 23:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796110823; x=1796715623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=qH05quIzDS6WRvRGPI2xq79wCazpfIu47f3b0fshPX1uxINCFUUoW1qMjxAALhL8yI
         TVp1ArcNfOZhTTsxuQ75EwCIQmfLaRIHC2O0USIZ2voOWaNkuydb6J2z3TIMYOD6rku9
         /uvWba27q5zbNHhsCdHV7N9eYW/284W7Tz5cXA0IPYRf9ckpru2feKAeiqHfg5CBNqp+
         Xkc9FxjyLoSggZQK5gPx6N5Xo/8Z6HLWQwJ4AzTw19Te0r/SYs+xADqZ82a5lq5tRyl8
         ENeDG8a92CutCJn6OAHjLrJeAjSlVOwfFWq88/PFhNAuL8WnyFPYesy2lhQaE84V9kCx
         T2Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110823; x=1796715623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=n/HEj53UDeAZzOhyuFydtJvCWF6Iv9JGanr3qzj9dbwlFeJnHicOQZT+2Uw7wROxO0
         jlB1WybRiy8XRTL4dhGYUbtNCEaGlhf5jCsjHHiG+r0P8BX1TmnreXF7/k3f8N6pS9Tk
         AJaEJmRxG77kbXcTktZBqWEdoTPbHebkFFif5mJE1ZiSpjqfA5X6015bA0h06wU911yh
         tDJKnQ2nhAlJ7KODPp2SqXaColWx9/iS1BDEPc24CV/jWsm3Ek6O4H/QGwayeTc6Efwi
         l9bRP72+UgpRoFK67e2RFpOhbEKz3jaJBToFt5XxlMq6NVQ0L1zpzk7u5sOumFSq606j
         IiGQ==
X-Forwarded-Encrypted: i=1; AL+hErE4A2zXWcuUR7+LicljjKzTMXklwzNm/ExxDN4dTvepde4KkUP/P8z/EiHps1ZHRM2dthnuByVSDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZvxQutpNKVJp8tx0j3L8sO/qCDiufAAiZol2TvAx1zTPTgt9u
	EY6ER9wt/Q31XYw8mqKp4MwHrI/v2umomwkKymQOEotyoCgPiIC1qdCxxv6pVbsOBzk=
X-Gm-Gg: AZFdTZeAr+oyqp37+tK6cK+GZmRftYisGLgHYttDqmErnzYWsHoumWlUzDDH5PFp0ah
	yTLOIaNk2dNiQbLveZAK7brA0pIQghmfjlTLsPfj81MIsPzJ5cK16I0LR7MofWpiQWGaubBGQDY
	5w+PjXeSvBfXBKtwJYkKVp2CPQBQPg0Tw9ZF+uoNMNVeT82YlXBnTqTEZwncG9jSixqgpM9K+3D
	8hdxDBNR/4ueL97u40K7cIBG7kkHaL4/Fgn7S58syUSIoefquEItBNEyHuyzVd8UpDT2s+JvaaX
	BOi36JAMi95V2hoD5+VfWcR3oFyFIkHln4neSNZu06NEVihVEn+WLhLTjri2xbwGP80XfGnf8xw
	+ZZ5FfAfFJhJ4awg3wKZgFT0JPtPBJFMVh4sgU0CMZTEdjBXWDy5yo+ukkZm5MkNFW1yHxzhGAh
	DYIzxeByrBegAy1XXgik7UEhEGxSfUIRepIRLiNPLw3QfVVxbgknkTnq7kDtBblVv/LDPKTniA4
	0KkV5y2UZT5MV9lgOCv8sh3qT0khxMPVnTEpDAQyiBHYnvqYLefwgH1oTBL3dGzC9H/Wmjl1Xuw
	8qz+hCPlb3kUL9QR9BrQrDf9ZYpL
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr31800728eec.4.1796110822591;
        Mon, 30 Nov 2026 23:40:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm111878300eec.6.2026.11.30.23.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:40:21 -0800 (PST)
Date: Tue, 1 Dec 2026 13:10:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Bilal Hashim <AeeSec@126.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rust: cpufreq: mark Policy::data() as unsafe
Message-ID: <aw5545xCAe1duCue@vireshk-B250M-D3H>
References: <179601931477.53916.8421457569118687551@126.com>
 <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>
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
In-Reply-To: <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>

On 01-12-26, 13:45, Zhongqiu Han wrote:
> On 11/30/2026 2:15 PM, Bilal Hashim wrote:
> > Policy::data<T: ForeignOwnable>(&mut self) is currently a safe public
> > method that casts the untyped C pointer `policy->driver_data` via
> > `T::borrow(...)` for any caller-chosen type `T`.
> > 
> > Because `Policy` is not parameterized by `Driver::PData` and performs no
> > runtime type verification, any safe Rust caller with `&mut Policy` can
> > invoke `policy.data::<WrongType>()` and reinterpret `driver_data` as an
> > arbitrary `ForeignOwnable` type, causing type confusion and undefined
> > behavior in safe Rust.
> > 
> > Mark Policy::data() as `unsafe`, document the safety precondition that
> > `T` must match the exact `ForeignOwnable` type previously stored in the
> > policy's `driver_data`, and update the in-tree caller in
> > drivers/cpufreq/rcpufreq_dt.rs.
> > 
> > Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> > Signed-off-by: Bilal Hashim <AeeSec@126.com>
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
