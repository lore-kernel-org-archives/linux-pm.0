Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751940;
	b=3WcKW9YM+MYpTEYYW4W9e0ejYaDX+nXjjU7niICtMU+yY+mrIhXQz0CYZNmiiB7BPrmQ
	 +a1qHb21MaCkjVOUUjyGisfJqS1dsbVk1WvaTuZ+5FLUhqNFOS/h938eew9kVv6cqDsRI
	 rtObXtRg3njmV/uanSIG+YZkToumtHNWRPXwGXwgeNPVUTVvb0IrQroQMbZ5cN3ejYYi8
	 f9vMg+NmcbrfC3BKK0X+EMyV9U5ZeAdiEDa4p5VKOiWNMt8LTupMzbyEXoQ9GPOJRgG06
	 awdnEv1UZoDPqt6T4OW4WQtZcTGkUE/bN6k/x0dw4hHC6cLsmimQ0X1CY36LlTUe9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751940;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Dbwogc6cJ7FeqcjFJelYo6vvtBrbARWEpjVOsJ6ol2Q=;
	b=rFGpy8JxCmZqZlJ6fDXYYZm+qvr0UFh8oetvLueS1OuFQPqffvfgIl3TmyFpDCJLGoQw
	 +BgtVYfPo9y1xvBIlI6DkDISEaL6cSEbi7JkBRuMOmNczNR4dGClZSj8YfIORa1mN2tkR
	 rEua08RXRcBTPdcFVcUrs0SY+/3I0EIDKvi2Ef7/yZ4NEVLzxk2rnhBO19CapFxqdUUxq
	 7Gu0u6lknbukI6HBf4rAX2097g6olpGjIy9X9bzpHEjsZe/GymqF6vVFjANUQXJA4Uc6d
	 TsjkxhYIA9cnLzL4jF/XhOhjgFSweBgyyqGcnRo05sOaBAHjcN1uY67ETnH8o/esgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulson-ellis.org;
	spf=pass smtp.mailfrom=em992990.paulson-ellis.org;
	dkim=pass header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=ftRdiQVr;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C75606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 17:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em992990.paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=ftRdiQVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=paulson-ellis.org; i=@paulson-ellis.org; q=dns/txt; s=s992990;
 t=1796751938; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=Dbwogc6cJ7FeqcjFJelYo6vvtBrbARWEpjVOsJ6ol2Q=;
 b=ftRdiQVr6cGVSGF3BbFBWe63+m3PrB4qcHuNWKJuKNirh7UNf4y/403EGpMtJsc6vV7Yv
 7zYqc2Y6gVMWo+vUNZLOOz2QKNneDp+/XrL2zcYWhoOmFlSh2mwuEoWKLlPavND0E4hKP1A
 tuaaT/PhlK0++jNBGNFvSDi8GowICApz69DCY9353+GTMmuQc2PDxVCY1dmkpEc4td6AlLc
 F1gz1zQIxDkoT5rXrqUKgRhLLPn7i7bltEgOXj6NWRyRBWKKojza9ETU2Hs5WRcvP355gfN
 zd4CzumJNKJRvyq8yDfAPKXX9Qdq8wCRB1FVBnXiSeb3VDRI/UJANsuDZhXg==
Received: from [10.133.246.224] (helo=mail-ed1-f52.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <chris@paulson-ellis.org>)
	id 1xazFv-FnQW0hPrajz-0jMJ
	for linux-pm@vger.kernel.org;
	Tue, 08 Dec 2026 17:45:35 +0000
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so17198a12.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 09:45:35 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErFyW0OlajP8g5Mi+P0pu4jZca1Y30AGMA+WtwwnKZ+3+gdIeX0YtagHekt88+EzTyJbPIYTPreHvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIGnnBpH8J5nTQDPiCALbgzhGicgh46MzfSh1gXcrUxBWEhCeK
	KTT0Rv6PH8w362ydgowv1WfhE4qldxh4o0/YhjOQjkAGNRzYb+RMnmBGNW++4pPN1/NbuDX/hc8
	5YCSvnuvF/Wt9MpaMue7RNBZDQ/oIETc=
X-Received: by 2002:a05:6402:4506:b0:6bd:5e2e:7b40 with SMTP id
 4fb4d7f45d1cf-6bd5e2e82a3mr2691478a12.8.1796751933388; Tue, 08 Dec 2026
 09:45:33 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com> <20261208104208.125856-1-dev@deq.rocks>
In-Reply-To: <20261208104208.125856-1-dev@deq.rocks>
From: Chris Paulson-Ellis <chris@paulson-ellis.org>
Date: Tue, 8 Dec 2026 17:45:22 +0000
X-Gmail-Original-Message-ID: <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
X-Gm-Features: Aa3M54qXH5Fu7-4K8UwtUnqrSW82o-UDV9PkvhMZQnO6xo6PtcOHHa8I6KAAKtM
Message-ID: <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
Subject: Re: [PATCH v2] x86/cache: Restore AP cache state while bringing CPUs
 online on resume
To: Andre Eikmeyer <dev@deq.rocks>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, rafael@kernel.org, linux-pm@vger.kernel.org, 
	lukas@wunner.de, yu.c.chen@intel.com, Juergen Gross <jgross@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 992990m:992990a9tohFO:992990sIjReWnLp8
X-smtpcorp-track: LZjGUo6-Oq-p.fC27OSWyvcKM.72S7Rw7BBgJ

On Tue, 8 Dec 2026 at 10:42, Andre Eikmeyer <dev@deq.rocks> wrote:
>
> Chris Paulson-Ellis reported the same on a mid-2015 MacBook Pro and
> proposed to set up the APs right away when the MTRRs of the boot CPU
> changed across suspend. This patch does not add such a check. It
> removes the resume special case, so resume takes the same path as CPU
> hotplug.

Hi Andre,

I've tested your patch on my ancient MacBookPro11,4 and it works for
me too, as you would expect.

My conditional approach [1] was motivated by concerns about the
correctness of making MTTR changes without disabling/enabling the
cache that I described here:
https://macbook-pro-resume-delay.pages.dev/journey#correctness-of-change

I also note the comments about mttr_mutex in cache_ap_online() which
suggest that MTTR changes are not expected on resume, again making me
worry about the correctness of both of our approaches. Someone with
more familiarity with the code than myself could perhaps offer their
opinion?

A bit further up in my document I described my own attempt to make
sense of the history:
https://macbook-pro-resume-delay.pages.dev/journey#delay-of-resume-changes-on-secondary-cpus

I couldn't work out the motivation for why d0af9eed5aa9 waits until
all CPUs are up before restoring the AP MTTRs, either from the commit
message or from the mailing list discussions. It could be an
optimisation, or could have been in some way necessary to fully
satisfy the synchronisation constraints discussed in the commit
message.  I don't know. If it was just an optimisation (this is my
guess), then there is no information about how important that is.

Regards,
Chris.

[1] https://lore.kernel.org/all/20260204-macbook-pro-mtrr-resume-fix-v1-1-25fc4326d06a@paulson-ellis.org/
