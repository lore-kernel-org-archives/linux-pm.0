Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685152;
	b=uqCCGtMOaStTx7EoH+h1a6/YUe7g2dvDmZxhleCk8UTFVGoQ8UX2exmuq8r8rXCnOUdd
	 F85kOAD8KUM1TmwsyKZEqpC5nMIjZZfUaNWSE27fCFomGRrJfrGIS8P1ieWAYFTXxHITi
	 j0593Md1RVhZu535IGQ6A8NQ6rRoOppnvDFqcQSWCbAOPCYbwRtVwmJPFIlYCvSWSgbpP
	 zpe1NySA6U8kHpgdMKHvEdQkX7VIRBFsmIIH9aIbcc3SEyYvWzL9nnk+3dKWvj1uq4bHT
	 QINWGTRWpPQx3l4rijblCe0IAUilascnwnX88nkdoxWkooknoNbi7yICHfJvjW5BR+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685152;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gw58Og9d8Gk2nNqnjgAcx0i5Hv7GOLTmaH8p/aQWih8=;
	b=UZkqQZRLgCrB4j+xb+K0FXFgDScZ0w+HnHCgX/3AnibC0VftRSRcbBVRUbN+eU3KygbO
	 WNisldk5OdnA+xk7pjrqmS1AlGB3zbBPaTkUjFRnL0U/VoZYjCigHptDSPIuSaV6MHyW5
	 7wCB9n8keQehXK9iT9BmS/0JxSg6TAiu6gHGrNEKFrzACUjdjpt/Pqsx0PgBK3u4Smuzs
	 RlTH9FWpNuyuSsJ4V0FkY2bgMfyT5RgLzbwgJ21UhEO2malKXYHt9TDEGFZWqUPkJO2WH
	 lNPFeJcfWNXwHT4M9/srNlMK2E14W/f6Dw4y0+TXkX1nEAwgxZ2TgmGoXcoF+uKKCwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9423C606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 23:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9423C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-71bd5cf535cso331512eaf.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 15:12:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685151; x=1797289951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gw58Og9d8Gk2nNqnjgAcx0i5Hv7GOLTmaH8p/aQWih8=;
        b=tG4cZfLu43kmi49ymaJNXR6k7cbqiDJKQk3SS5XjO1ngYK7N6IaGU6vVB8JUurTJFf
         yGfL98FueJEb4kIuMqSo3gZ0bpwx7RAjbQT7NRqWNrR2gHqEKafGyA2cAKvL9pXmKIkD
         hqBFudrL9Jztjf1awVdDBQ0MeCtXgb2h6cpLnJtVd5K4/xDkrX7Lx3rd/ovH+u4rrxte
         jW4wa5dL51o5Dor/nct0EY13dEZrpjNpLvWhGladcDkX/9tSe0oSaKbUC52J8WjBnpcR
         CDetSsWhW54azSZIxS1dVEeWNuz19uItG0MurNMH9B5b8CB4upRMJuxIL83klTi6QHjd
         pbYw==
X-Forwarded-Encrypted: i=1; AL+hErG5B/F5j+9FHMf3jhK4Z8piRvbTfLYJxPF8QkRszjgfz9IbzmI2lkGp4X8MIRZhU7t9c7AH7Ob91A==@vger.kernel.org
X-Gm-Message-State: APuU4Z91Mf9ykTMb1E1mCpmLsUhs8jkoQuLfJKVIMWYQUf4TVMp7filS
	P4lo29xgqvkVAHj8fMGtExQLN+94NPsoqq+Etmr5oPD4EcpWGaKrLMup
X-Gm-Gg: AZFdTZfjJGuaRuchx3Ahdnr+FYno41hgS2KraKebne7PcKd8AZIKss0olEX6bS2bTEA
	ni2FopEzL+tlJljceQ2PG96tyzE9bNEnRLfY19vGO2GzTbqW8S47ien44ltu3lgadW3s4hSOF1o
	3QWhZszMvI6acxdi/4ZaCdiDYna9K/OiDEZZ8EMBGPvHIkbUtE6PcTGJLJCWOz2q9FjeYHzGJrD
	Hfh2bELSKUB6paNBif34n1j8aVrrunUBlH2x0oPxGEowIZl+ctBCVFuJiqMgr/JJpatmAp6ZITH
	58ZwJdFZh7prpAYB/v6vPK7ZNnGlDF7GAKJHF7B9amIrvAX3nzJf8HWoF5GXz6/JcxlyGNbi502
	N5KrE8R5C0CWGZd2efOOvoOwOS1VHxqwp8gBc7nz3Q5LJhoEYyRJUoWcnxOsjg6S6WJvW6ed5FM
	mkuIJubENMcR3aP+gc7mrq17LwQQ+sUzz7yZc3bxJwVviBYewcOhY0VrIsQ2nk1oTfbMVD60SK6
	2dbkeCiRjICDwCAUWfAQRpfaTz6SCkNevZqc9WqqWd3D/ATJgUhw4P05aLgUu1EO19EtAN4V6TT
	n0RNgminlEXt9ZFbVJoP9c3LTg==
X-Received: by 2002:a05:6830:4393:b0:861:5d56:bd27 with SMTP id 46e09a7af769-8642a2297f8mr873382a34.7.1796685151428;
        Mon, 07 Dec 2026 15:12:31 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312cdbsm12398393a34.15.2026.12.07.15.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:12:31 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] thermal: int340x: processor_thermal: Fix trip restore on resume
Date: Mon,  7 Dec 2026 17:12:30 -0600
Message-ID: <20261207231230.548380-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f245867124efc29f329be54519b9990d6e8a9d62.camel@linux.intel.com>
References: <f245867124efc29f329be54519b9990d6e8a9d62.camel@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 2026-12-07 at 14:38 -0800, Srinivas Pandruvada wrote:
> Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
>
> Need :
>  Cc: stable@vger.kernel.org

Thanks, Srinivas. Rafael, could you add the Cc: stable tag when
applying, or would you prefer a v2 with it?

Weidong
