Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958735;
	b=TLSpqZRBxeFjXTNrXUjczsevNB74ciuMdlvCdoVHqEvgyeIfYE3GVsxRGI6cpBFfYhwd
	 HF4UXESE3LdU/HTTm78S1iWLrsPgG+ItRHnVstDHoe7ERGR7oKe3w4AUd8I5Y0WV6CufC
	 zhEpwK/wxslg+g34svImV9MTq0WRUpvHDOwEHG+PTUYl2B3g/bFlQSQ8m/kv1X6Pi7wP8
	 iBijuBGyTvrWHSNjJQ6VhuWe63NalAxPlwv8dU3kYSgOK2pEA7U+ZPKbotwY5n+861/aJ
	 2gIB0vv+Jjc2Z1ILwhGdBVN7ZSNdxknw25aJEWSGbMoSZa6iCWLuk/XWsPFw8K8mXCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
	b=bHyAR2vmyOFkbSJf4k3Q5JwifUvVwCeUCb3RMWqHn9zeBlIW0B1ttqdiQPnBrrcNWMqy
	 15rN7lXPcKmyHiVffcCVjCUfOxXVJ5hEoxdtzvwBzjZvQhkwJxC0j4KUY70FHlXBQf20m
	 nLH+NcT7GUPQABcdPKxmaxUMESKZPgd4TRK8FpvvMpvJowKZgdGJc4KaNl1XYKiFWtxcj
	 pbzVMMVeLsO3UPh0Iezj0RvtZX7+4WZJp2x696tqD9LtdSMtYEwDB8C1TOOpfR2nAgMD3
	 tW9BtKHyFI6eL6hhgejhHLR8SrePyn2CbPCNWcGnMjg94uH4YWXQXaqv9U1yr8pIpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qWEzI/9J";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB97606A339
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 16:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB97606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWEzI/9J
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1416726c88.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 08:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958734; x=1798563534; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=qWEzI/9JeaJf3OORVjYY2brrxSTA9IHzG5K9HxmkEW7zIOx7j73FEFVL+9Zt6oWqVf
         RnUsSOGDMMg5O1sLYxWFS+S6IBgAOIY3PvPO1NIFdWbjNb8Ow2GqGZXgqe2SLIY8WuMw
         lWk4UbNUQ1TAinklukWVD93JIYh7UNkeNDTy/gJsvzBTnnD+pkjTc6E7ZkQb6rGKnemP
         SJA0Di6XyskieljkhVGsVGEbLrDIjD79DNvY9uqs7vsdsbFRiNH8Bpa3QlxEMMB4YOoa
         q3hwO5aYT4lhMRfXXG/hhdbZ68ka+ubuc9MaWAbXcp5O9/Tb6B8PtjKuUkOhWHXazMQv
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958734; x=1798563534;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=qYdcaicFTHk5SCIJ7H1YE+ehRPaUEfVU66HSWhNUsBjAueDnmj1cCnYIhLQpoF1FlN
         UXm9pUlIr4yvaHPvsP1+L417z15k8IQIk2pNKjuA1RuBfJWfexkrQauxO9/D5Ewov2x5
         JjQaKXLuIQ54aEpleo4t+6032Ffv9AgW/dvMi7b0Avm2Ke9LOyPhQGNUoS/OiaP1Rl9Q
         cNNDKTIdg6NT9pTBp9zK6362iJCsOS/IOmK8K2685/ZhJMYzYGkeWqpxIfte2t6eia9a
         TYRqSXKGyvhWTsl+N6XzAZoTQyOznXcy/hVbp+3XTN6Bml+B3J4l8WXEJEs4hyOWUMdF
         cTSw==
X-Forwarded-Encrypted: i=1; AL+hErExtCKJOs1ToLeh2op1DK59iL0hCDvlA/NV1AGQHJm1Tjd3NwqCpYs4NsNuNl3ACtgI/IgWXkre+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFO+9DBdoL4msJzGx5eqmZbxbPBvyQZ0xJqRtpMUoAHFyv5rBGd
	ZaK3dkqEhu2VEc6QQWqlm/pizHFLyfzbfckonLu0EagzX5Er2+g3xCQt
X-Gm-Gg: AZFdTZdA1KWFTq9Bc5/7/4eFRS3ff9SSHAOHy8OmcCAROeDFKzoNIF3EsRedqAxI6ws
	45pBSCG5UHYWYsCz6gMbEim3SZBZqs76DyiLXcTphWY0UB4Rqtlv+Xjl7rdBa6el/uBGdggJ0g6
	S74lygK12yUmXLhDPjsHeZnj+rKbTKNmxgj05jPAU5ymcBV3b3lA7qL9kEnawXedZVpQQVO9Llf
	r9bTJ3FnMIUNVJtu3SDZpVdmRCd2BTYwG997yISeZKb0KWPicTkNUnc1umc2ojB8YpDsI4bQ+Cq
	QBdCFIkHt9JLj2yjYLfBcQ5dPX8bHe3VX9xSePy+99otzNLCcfDF2I3YrwiGOI+MRrF1KbXNo+/
	b1TXjewXPn4+4Y0KvVk7RZRep1EY05pTZrVGC8cpjQWPAvlHmn3hbgU3q5YL/0OlhYJH5rbJ5lH
	R2notXSS6+j1ovVSWjEhqU2BDka5FPb+M85Zi/mHL3C4FprDhDWv0fRYs4uMFS1qcTFBryJf+2M
	ITqODw9xUDdwizekAZuBI54D0ZffJ5d71Y6GfC1nA2132K26VOTTsp+ixa3qL9DbRvkQKJ3kVcq
	7NOmi5nfQHkBYW5Wr/U1AEqEjrCVIktvLz24orAzXgnHmZpv7jqyZw9rvVBGpr65yBT+g6WhH2W
	dCdmlL1oWlwB1K/Fw16nhD5KOm3aRjD/IISVV3uov
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr2302601c88.14.1797958733828;
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm23811269c88.4.2026.12.22.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:47 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Lee Jones <lee@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v3 2/5] thermal/drivers/qcom/tsens: Drop __init from
 ops init callbacks
Message-ID: <20261222165847.ahngT%mhudan21@gmail.com>
In-Reply-To: <20261217162622.3203486-3-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-3-lee@kernel.org>
User-Agent: mail v14.9.25
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

Your commit message names deferred probe alongside rebind. Here is a field
reproduction of that first case, with the trace, in case it is useful for
the stable argument.

On an IPQ5018 CPE, driver built in: the first probe defers (the calibration
nvmem cells come up late on this board) and the retry runs at about 9.4 s,
after "Freeing unused kernel memory" at 8.68 s:

  Unable to handle kernel paging request ... IABT, level 3 translation fault
  pc : init_tsens_v1_no_rpm+0x0/0x118
  lr : tsens_probe+0x12c
  Workqueue: events_unbound deferred_probe_work_func

No module and no rebind: an ops table pointing into init text plus a probe
deferred past free_initmem() is the whole recipe, and it reproduced on every
boot until the node was disabled. The board resets each
time, and disabling the tsens node in DT was the only way to get a bootable
system - which leaves the SoC with no thermal sensing at all.

One caveat I would rather state than have someone discover: on this
particular unit tsens calibration fails even under the vendor firmware
("tsens calibration failed" in its own log), so the change does not give
this board working thermal sensing. It turns a crash into a clean probe
failure. I still think that argues for stable: a stock kernel should not
fetch instructions from freed memory while booting, whatever the sensor
goes on to report.

A Tested-by will take longer and I would rather not offer one I have not
earned: confirming the fixed path here means re-enabling the node in DT and
booting an image carrying the change. What is above is the failure, not a
test of the fix. I am glad to do that run and send the tag separately if it
helps.

One piece of housekeeping. I sent the same change on 2026-11-21, before
your series:

  thermal/drivers/tsens: Drop __init from functions reachable from probe
  <20261121113605.jDNtw%mhudan21@gmail.com>

It covers the same nine callbacks in the same four files and is still in
patchwork as "new". Please take yours and mark mine superseded - yours has
the Fixes:, the Closes: and the Cc: stable, and a tested tag on IPQ8074
already. I mention it only so the two do not get applied on top of each
other.

Thanks,
Muhammad Huda Nugroho
