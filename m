Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568664;
	b=4KcKkMYyG9VydVaxLWpHtNMI+dvYytV+FnjueUWL2kT8xCKf3ypNQUPqY9376CklKjg5
	 uLSiMVl8u4PAeoP8xovkbMEXW4n0TzeiPKYK9gdmBDuGtHKHa9rhaS77/mO0tzd9Y0pqx
	 q1/Bq8t9lxkdjQHv8CAJjlk3v1io7RexpXuQe/qqQdoT5zgrSl0S7+x8d+xdqkwo4iLdo
	 HCvOsrI0Nls9MbpPRVCXuwBBIctIC1IBpEtm9OxyGim6MEsNLO+pAcH04MPIVfiyVRFw+
	 ufPwz0NhcGOU75pa5Evkazmdx1PYQKhLEo5Ndc/cWtQTVdB4/F3hiulf5jHcDpYPG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
	b=EsE96khDzHRDSMgBI2yAieXwzlygxPslG4tLkC8cPbfnernhF4PAH0IthmSUz0YKAjch
	 2FGEAVQne8R6sicKOk6hU2dmE185jjrJtS2KL+JR52jF6HOyCuCDgLTqPEjV/ruM+NNNl
	 ZUDKmhAOANs+NshHp/tTvGk83ojPo4tJM3SgHae3ApfK4EjeASQYd9CdDPA5PHk03Ly1I
	 WjIiXz0aQqi3wUwnl+HsWPyEjGRqR4TBn4GqptHORJRUNyZCyrCAuHwztJEGz0mAMbCqI
	 4HVROw2QO3DRWov7StNR1SOSPwtySS8R1H1vP5l+LXcD/kpW/Df2UaiqkXk05avIMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jimzpp3S;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A35E606A32C
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A35E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jimzpp3S
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2102354eec.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797568663; x=1798173463; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
        b=Jimzpp3SxUZzk3ro3gMoJ+N871AUWgbBBOQ7IKoOvrly3xfLz04evozYA3ryBiWM5t
         vr/+9gE6vf5RPqr/ErAJW7dpWui9YqfPivdleNSgOtSPwEh+rzgNr4UteNsNP0NHfZEW
         kQgL9TlwXWtiYMPAqWTYmNrhRidaaW5TrmsrzVSmjQQQxTwhBGrMU9zBtxuLKfC988Ov
         TtkqvR6bM8pscj6xmzJI7BZYbmVJkkQfE2hwqs54u6raVieDuwK9E1hZkSSFPUKejpgX
         Wtv0sJtUbAHK7S3Qze/RlwRuWeplo5Nofhtv/4s/D2Xlr+PLFBmutEhSm2u9qhAGcVW7
         E9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568663; x=1798173463;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
        b=tOED0c/Wk50yaAhWrt0rbeCXMEf1TS3J+If2D/5usrGdyuda+ttLQ20Qb8yo7yUPxd
         exuXzx+c2v5txPdktbYCHU3zhxTZUcAzCddae5t7ISSZ+MF0TVZYj/VXMiCTJTAtTvIb
         TQby//hUykX8yAb6FQigRQrK01lRhLllPfRQadoNd5a0c0UPcQt3aqv6zOJeJgU0ZX4B
         +BFlL9c/wYgsgUNbPQdZIzz2EMgKV0q+E1/d0IG5BV3hz1ZzYPhvcopab3zf0wEQ8rxK
         TyH+eCOaEsSAzcIvgdq+4OvpzIUFahJeFPtsmPNurUREKfP5a3LtrnB252ko35fwfyp3
         8jOg==
X-Forwarded-Encrypted: i=1; AL+hErGAKGWTPTYKXfez9o3yraIejAWwDWVWPMKqWpzyp3zkTIJBVZEi0RraoA6oeb9SotoILyQXaONiEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uETeX0s25SXv9m9bbSd3Fni6/oB8euU5/UqF5HBLCuAO7XQcc9E
	oMwRnvh0LkvZggMCert5T9c+m01Evpgh25rvgFlgevjkvV0QO/NQpqkobXhlHatvnhtpbRWaTHa
	jKc2UyxM=
X-Gm-Gg: AZFdTZcxIIlQRg801+Y4SA3ywBRmgBAEj2i5lnP/3UQFKyIWitJfE0mt4xHVNZUbdJ7
	pqRrhx9LzIXGgpwRI1bhtEULXLCq0d8xl+3FNaVszfQt27CkW/1Z8asTAcaWPejZtjP2ObkgrSX
	Cfzz5dpQl19Nrl7Ar0O6oWGrpCIQWrIxpk6nmmP5brXSZufp9keQd9HRc+MYdiOofGGykn0Abwh
	m4BG8Im7CCbQoAeKBl2fDVQ2gtmnLTxMDe/Xvx5I+UIP0vo/B3jY16oY6sM01g+xheYvMSHyC3h
	40mxAl8YI6vtmPgYaUn6uHJ3LGfZScBsYxyuPTfb2/+aq74mfRp40ZxOdK774gD9I7viSHfUXHG
	rBGfnQTBorLiZePwYH7VRipCnTPIxa1NQvJWKQo1yLsD8AOiFfvfZVsyfCpkklz5c6V/YYwtkma
	p4N2O+M66rFFUFdusJN6iLS7fn5lrhcZp844NeXmf9dlvMnlTTE1geJgSusWJKQkShN892jUPIW
	UNnPMVkGnr98BJxtqds5Nhl0wLNRNFXPXKFlPF5Pt/vmrtF/ymHx2zHY4++MxGatvK1qcBiD5xN
	5iboK5VF+PONIw5ZrC1kDaBGGrk9FUncpMi2yXCEkBN9mx8MS0PsME5WkuZ31G1Myjod6yvg
X-Received: by 2002:a05:7300:80d0:b0:387:717a:9086 with SMTP id 5a478bee46e88-38a725f0702mr5303171eec.21.1797568662792;
        Thu, 17 Dec 2026 20:37:42 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm27440189eec.22.2026.12.17.20.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:42 -0800 (PST)
Date: Fri, 18 Dec 2026 10:07:39 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Ananthu C V <ananthu.cv@oss.qualcomm.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Message-ID: <ayS4kzgzM8RNwxg5@vireshk-B250M-D3H>
References: <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>

On 18-12-26, 10:08, Jiangtian Feng wrote:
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
> confirmation.

Why will you ever have an all boost table ?

[Also please don't post news patches as an reply to other threads].

-- 
viresh
