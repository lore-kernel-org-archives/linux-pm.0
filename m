Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066038;
	b=YpYyHLWvixtrMp9G9gQ39i239/QGt6wZD+lC+6VduWx5+Ya3io2ajv9u7RfXFtmcn0t6
	 SW9qhVh7O6Xq2e0UEyoO2YbGbV/BNvJ+eJ/6Emp+jyk428XqPf3aQ6NWRT31XI0GEF80B
	 MxNTAu5iavEFyAolyEESFZU5ZUVis5COUUkb9dAyDOoMgNQ4/GD3W5eWbt+40w8wfNFpd
	 cyk0nteR6d1SMyCjYLqLrC9aVMyooaX+XEekQLmOo8y/43c0qpQNWy9Ftbp8slJtzrCJN
	 2E1rMDltfmR7BxoGWT9++LSnGW32b0wm69YQchBn/Le5zFtRNIgFEOq4aEpcYJL3vrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
	b=aXN0b+yHG1AUIL5f+V/MRbscY3f4aSAkxcmYSJm2LBdtzskng37dKEEDr952SjkDj5su
	 7qARNXtoUmZCvQZL6aSuWttCLIzX+1IfoDjuGVufjax6l0kXZRhZv8UAelXXd4G01sddM
	 7VKgEqL+PMypkGHfMsACaWCgjf4HSMS+U/0Ouj56/edddEjO8HxiSDZQKDfCHD+62uAzI
	 JM+gT2wyuTN8QuEu0oxAsojozYyQrY7tIH8txPZqcJ1Nb8Nm+RaWLbMQo6VlPd9PnZzdI
	 hkSeW8Mxxz/Ip655gvoyFKqU3icoN/iau4dRB9Ej2D1YJz345YLwxQBDaI9+06GI4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UdVtOkfv;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE4A606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 19:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UdVtOkfv
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so14456982eec.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 11:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796066037; x=1796670837; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
        b=UdVtOkfv2oMlR46FsIt3FWDBwiPVHEH0UxRzE7gDKLfPUCuo7PTX6uGA0/Gws9TNJw
         mPL1mCPtGQ87T52qGlDXbObKcGbRfl7q1u+UCZ1bEGzyZQxQWkrIrZuPnH/aVA2qkVZ7
         UMvz3joHiH9b54LPaeXQKs+pexi9iQBrsizmQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066037; x=1796670837;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
        b=V5xS1MOBI5fxdldbkk42hoU5EQDEf5bVzAFd2uXRvWVPcew7roPhdDttYwwvOnMTob
         oWc0eMHofm5dooTWxk/pJ7etmsapyHJhPAE8jG4ib2YGfH8yRG0jKdPxwBieZ77VmDsz
         C9nEmZdX520GjxsoBZzHX53/7v1PfWB3rnX+DraU1hgsaChajPrqpSC6lW/FF258R/lQ
         SWSrsSOddmrUs85Jxg48cF7gu4b4pgvQlLxwUl+SmTZlFnzXRrlEyar4u2qnsaKmtukM
         MKYIJgg+IjYfG1eTVECIXeZ6+Xe6Njm3CATdBVnCPR8ZSW1mjZ/2FmdjrjrVNMoeEQy6
         MMXw==
X-Forwarded-Encrypted: i=1; AL+hErGPgRpmTKle0XCCkPsMD8aQOEbLBpZpp0mj3iCNXA49s8Lm08T1l8QL8GMRSeNjHDqMwGMqkMhOag==@vger.kernel.org
X-Gm-Message-State: APuU4Z8iuBrG2O35GJnVm3Y929JIpaJkLoFuGMH3TyVKB3nIL5PMq+07
	q3W4Tuukm7uQDTZpVFR2sqwxbeO+LkbChAMOuYE+wxpvnrIY1YddcjPlmo85vttVDw==
X-Gm-Gg: AZFdTZcBNAYoS/94GRWWQ0sscy45KBn9LlWFisSag6kKYUKugpCZE2SXwP1KuVEAeRs
	Lm4Jl2o8X+JA8Kk4QgktohS7WtU67J91ejMQxZEDSPTEBmR/2jswIhcpNAb1nWYQkShiqH4cVKV
	53mMg9Mf4J9Fe0y9Nb4B8lGJXwQ2uY6+BKjpqmaDrQvWok4sngmywjihvttLOMx8ZwS1HxwrHU1
	KukYEz5N5hWaoVBO8B/3WTBvfCGKDyNX6oOuZIPsdQD8NOjXIkrwW9/w0yGpprn9AKg7zRP/m3f
	w5feR/gpc+yu/PvrpUvcCGF9Zq9l+m5eOUYg9wG8sBPLNZkgsPiIbAmDWiAQdyA/FiKNDF28LEK
	T3ACyU1rnK+77sBS+wYCcUhN+hGBIUGvr+81g55Pt+P5WtVamng3PcMm0Yv5EeYto72KhuIjFoq
	W/L9b+ZZ/PwV9U4JNLft3gdNk2p8KWj3wlRh//kS0ESguOlSBG4cVg6NEzMlXmPJzhPlTxmfhHv
	a3chFH4ydZiBlXCtF+e9svzfz5SiDAjNunnJWauZRPh3+MoUFnhExMFNDLc4nBiyHnRcB1QIdKR
	Vyse2PBVxr/GMPkbhcMxubjZlj8FnCvZOvXONYFvV9AFZiGxPnhV8ps4TD0iRmFRq0Hb
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr39491949eec.13.1796066037265;
        Mon, 30 Nov 2026 11:13:57 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d64c:d468:46b8:64da])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-385666e96bdsm94912017eec.7.2026.11.30.11.13.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:13:56 -0800 (PST)
Date: Mon, 30 Nov 2026 11:13:55 -0800
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Linux PM <linux-pm@vger.kernel.org>
Subject: Re: [PATCH v1] ACPI: TAD: Remove redundant pm_runtime_suspend() from
 probe
Message-ID: <aw3K80jHdH8sG9Bh@google.com>
References: <8773776.T7Z3S40VBb@rafael.j.wysocki>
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
In-Reply-To: <8773776.T7Z3S40VBb@rafael.j.wysocki>

On Mon, Nov 30, 2026 at 04:09:33PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> The pm_runtime_suspend() call in acpi_tad_probe() is redundant
> because __driver_probe_device() calls pm_request_idle() after
> running the probe callback, so drop it.
> 
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Brian Norris <briannorris@chromium.org>
