Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011550;
	b=hg7jt2qaWDKR54AmdaQcDvRkL8EfQoFxy6XfYgLs/2+AMD2N15ltFc3HauxlNwM/x0Z6
	 WOHChWh2bxRjTgN/BZCTkDVWB81xJ4lfA2jcZhS5i8vC9fhQ6Zg0h1waAaj4XF5ldArC9
	 nuHWkCApMST+NRygG87VHVkVGfMAu2A28Uc0e6FkphiTvM67/VcSA5Jr5wZ1kjLicMMxL
	 8m9dxh+qXaI+1He7+BCyUuqNNcnHSpaJNMY4rx0iEo7aA66AHNxV8m6VUTqERyGE/fHOJ
	 sXFb/Ii+rDoi3QhTMUbjuqMxQKXE1zy3M4YovCpvI3CH/G5gjAW20k9JPOzpR0BVoHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mKHLMHdyooaXLHagKr3jt1KhxGo8RboeyB8+UVKqyck=;
	b=NvVe8ksgDvZoYwShsmwU7czrjktA04unxXoj6607+tT0oNw/neWCFQUqdJExDHsCSKxW
	 VbTW2C7F5FM959XwWoMmQZn9Cvwe7pm7ntmGMXsK6DoQecX+oj5cHQMGJ7jiMh+8sOGZY
	 YkdGAm0hklbl4ttTNpxbBfiya2MhP7fGdPo21zL6BQIiXozeZ0km3JK1aORlBQvse8mzw
	 IK42G9FTQo1uWnF3GOaJNPgGV5BPOL+Ks+dEPEviBECkx33WfBP/oZ9/GosQB6Qi9H6F+
	 pyKJ1tzQnoI4R3Z7WEaCQ4SqDGT6p/6epkcfINfSJAB5NiqtFraj6cuX9d4MjM3ssJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TQxpphkF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689AA606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TQxpphkF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso2827512eec.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011549; x=1798616349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mKHLMHdyooaXLHagKr3jt1KhxGo8RboeyB8+UVKqyck=;
        b=TQxpphkFnjh8a5YacmG7fZFYOz7HZWSgb7ejnyedok2yAqlg3zUGy1jDXU5jKN+zbS
         9pWyjcsgwL15w4qiKYxhdZcFmnnpM4zwWrnJSg7mnj5bARPR+BHt0sdsrIniKyMSn7ii
         KW54M+TQTLjElzJZbKVkTfSQM9rFe+CjknBZnD5YR7DZjIVbrUAKvnh7uCkwCgdiSbvr
         E4/KoLTiBvxWWns9GFbQJ1kmvIMX95PNR2ulPfvwM9aMIpEuEvjbhZ1ztU6Q/z/p2bH9
         O28CQi2/pPVNa9zOsvwEs0RkEGz574JkhQ2Hx2OKqDx5DWid+tVem/g7CvNb5Nut+6nv
         BfMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011549; x=1798616349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKHLMHdyooaXLHagKr3jt1KhxGo8RboeyB8+UVKqyck=;
        b=c9XuEdTD3D2Fi6GxNo74ZMZVjhDGqKsgzl4Fv++VMnYVuO2Ujlw1bgTmwSYF46dmFE
         hWWWRlCX3ApJs8Lw1O51TAU9aI0/RzEjCYrXSVJE+9qlGKQ6+05d7sGH43F/aV5Fr11j
         SP0ULiQxFc/vcDTRg/jk9Us/vAQcrOD2C7ia0x8WvUJ+Kqj3XtvrNzY9NRAo0QzvqH3k
         jsFdHDvKKC+iv1mBXwWPFR64n3oxlvsdHZWWEeXAJzxTsHznQUe10ATTZyTjCuMFzJ72
         uu2LVwwDOlAmXTEfEA01lu3umrRQ73R28kPzQqTBzRNRP/QI7zAjtfDD+meZp8CPZFI6
         leQw==
X-Forwarded-Encrypted: i=1; AL+hErHZJxYXDcL/9/iaB9lytglY9IaogGdba+OZnFvw+2mskR5QJ5wkafRFSpfnzCvnrVZ29T7AOLsRyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFib9OqUPZRrh40nuYK9tKGmupLRzscTZdyIruMroGFjDMQKt4t
	/puPgxsJD3W62Et1cpBUBqzGLl2SgaZjYENB1E8cPOoL1p+HE0uodr93O7XfPF89O18GTZs4xOD
	GQCoV
X-Gm-Gg: AZFdTZfprjnaZFtSJkvQgovIfucBHriDjpLAJT2RtAPXsD9LXrTdjjfomk3OsiMchtL
	79KX4pNpK6N/KD3GB+X2NyqXezH+4G0SFYXPzd/URUMkxGqtsUhxRscQr3Ule1p3J8j+cAVXSxT
	TUSabVO5Hj+vdMzCIMd4lkRIg1On4xua/SgGuAknL+fgU6JxttN3x7mUjNN3ijMG0xi+8+aGe9O
	+8SK4aS6rcLqKsb2spkHvTrPDIlCi9ci35twVCXNZ8O3wTZeW6iNUE22wzO4+7fOQfduTSfFyK0
	hx8jVmYZqvRbyWwDD4t5Tc2M3vvYVKmPqPfb775YdNKTt61XjQh7d60S30j2GzSpr1uxQbovb0R
	XRwdaJloMo96aUHw17PwZ2SFdgJaJSFgo5PYRlZLE21apXGHNWHMpM/KIynBSrbOCZzkNTbtSbe
	Ij4PGTEk0gd7QREn/EHxKuRQ6MAgSR0Q1klou8abqHJA5fz/RcIVf+9+MdG2WARj265VUPd2kdL
	E4/1hBdmGDhmuSp9KHQJkXCY+LJUj5Bnz/1BwhHpRai+KDsqEN+UXbIsVB6VzVyoasdD5afhMmI
	hfFzP4Ro1J8Y9gfubo3laH6J+zajsL3mO4sR6ChzsP/rACzoA38=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr6148083eec.4.1798011549143;
        Tue, 22 Dec 2026 23:39:09 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm42710819eec.6.2026.12.22.23.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:39:08 -0800 (PST)
Date: Wed, 23 Dec 2026 13:09:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	ananthu.cv@oss.qualcomm.com
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Message-ID: <ayt6mQZJM2_zsfzl@vireshk-B250M-D3H>
References: <20261223034130.256811-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223034130.256811-1-jiangtianfeng@linux.alibaba.com>

On 23-12-26, 11:41, Jiangtian Feng wrote:
> cpufreq_frequency_table_cpuinfo() skips boost entries when boost is
> disabled.  If every valid entry is a boost frequency, min_freq remains ~0,
> max_freq remains 0 and the helper returns -EINVAL.
> 
> A fresh policy starts with its local boost flag clear and validates the
> table before the final boost synchronization.  Normal fresh online of an
> all-boost table therefore fails before QoS initialization even when global
> boost is enabled.
> 
> If an enabled all-boost policy is nevertheless constructed, a dynamic
> disable also exposes inconsistent rollback: policy_set_boost() restores
> policy->boost_enabled after the error, but the cpuinfo range written by the
> failed helper is not restored.  The policy can therefore remain
> boost-enabled with cpuinfo.min_freq set to ~0.  This dynamic state issue
> currently has synthetic-state evidence; normal fresh online fails earlier.
> 
> Track the minimum and maximum across all valid entries and use them only if
> boost filtering removed every valid entry.  Empty and all-invalid tables
> still fail, and mixed tables do not use the fallback.
> 
> This is an RFC because the disable semantics for an all-boost table need
> confirmation.  Keeping the full range makes disable succeed, but does not
> impose a lower non-boost QoS ceiling when no such entry exists.  If such a
> table should instead be rejected, the error path must preserve the previous
> cpuinfo/policy/QoS state rather than adopting this fallback.
> 
> The pending boost series linked below independently uses the full-table
> maximum for its all-boost QoS fallback.  That fallback is after set_boost
> and therefore does not itself avoid the earlier generic SW helper error.
> This patch does not implement the series' separate max_base_freq handling
> for mixed tables.
> 
> The OPP DT binding does not require a non-turbo entry, and SCMI marks OPPs
> above the reported sustained frequency as turbo, so this input is
> constructible through production code.  No specific real platform with an
> all-boost table has been confirmed.
> 
> A real fake-driver A/B confirmed that base fresh online fails for both
> global boost settings, while this patch lets it succeed.  Local/global
> disable and re-enable also succeeded, but disable left the QoS ceiling and
> an actual 4000000 kHz target unchanged.  The original fresh-online failure
> left no active policy or QoS request behind.
> 
> The v3-only arm still returned -ENODEV for fresh all-boost online, while
> the combined arm passed all 39 checks.  Both v3-containing arms lowered
> mixed-table QoS/policy/target from 3000000 to 2000000 kHz on disable and
> restored them directly on re-enable; cpuinfo.max_freq remained 3000000 kHz.
> No real hardware frequency, power or headroom effect is claimed.

I asked you a question on your previous version. Why resend without
discussing there first ?

-- 
viresh
