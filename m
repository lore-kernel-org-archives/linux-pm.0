Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583570;
	b=UKiZpge0/RglK9jPlOYcqBzaxqM8CuD5DUOaqY8a5S2Ej8BrGi83O8rLn8HZKAxfhDrA
	 FU46d+He+N0SaR8A2/+WSvCj9t9M+frdCiHtzRobnoHcRyjdd84FRtBqUyd5ldTsF45SU
	 t5RxF+plUfKqDW7egdPTq85K9Os0fdoVPENbbQcNuCvdcTy1jq7UpNIK5iWZi8RuI9+c2
	 RZqBsQcO6Poeib5xpM6ox0Op3aCw2v0x2lHOFdM6DiQ3AdsK1UF6umsDWijFE+IH+x4Fm
	 ipAPJ5GVaws5ntA9yEDoRKXfqa29WwZjsTAp7NCG63y29UcvCRzG/MKY4iFyJvo+Tuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ApFd9GwiFNaAwU/bjFXZ20gg9E7oTr8p81I+lxXh6Q0=;
	b=pNw7uujTHAD4sIOEAY+RVimku1sd+iyg/MK5wf3KyTZKn+9J8Zxpsh4nON0I87V6fJqF
	 Rro7icSlH/2jn8Bo/YqmsGCcmThMaSEHYh/klXVqw5wBLA7G9l8NOSRlt+4bgVcNEDqE2
	 Luw2wPiMgziB0MmDOlvFxM3taER/ihF8nE/ACkfuTptieqlx3V/FfnzylfNgRz/BdcQr5
	 NlkYJz/LEFmwgDYoJRdgMd/5xn7wMT8nRermYW5iZXkXuyQU672Q7WCuv0nWC++s1l8m/
	 Ayz7+8hYXneYsMFL0io/6iUc289/PlWPfZh0MFdM73b3RKhO7Q4lKmZc/DSrgrAYm0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jizkowq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F718606A31F;
	Sun,  6 Dec 2026 18:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jizkowq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083781F0092B;
	Sun,  6 Dec 2026 18:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583569;
	bh=ApFd9GwiFNaAwU/bjFXZ20gg9E7oTr8p81I+lxXh6Q0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jizkowq1y+giGm+z+cCyzSJHLOlAP0ZHU3X9lt0IYOW/7t80e7jBxJTTAEoFlVR47
	 l8QdvJ53SeIZBqhzi6phMWGZeMauBIz+DnU9KrP9tWyZ5HuIbLDyEMbyzvE/DL8dxJ
	 CVWrzuA5If1bYASseUzWGYKPjmtLncSKwu+iqYlGrSipqkMP4uiBluFr32Bo9YBvYd
	 W14srWrGEhisYT/2cfF5IraV0ucAts/vfh2PwWsdGCv+VHBU8VzQ8LcxB35AJF5ZU1
	 OPRUx1SKwtH4By54NHt4g/lxx8zH5xhBXEdPN09KsVruCZmL75DDIfwSTeFYfFqSkj
	 8yYpmIyElGE8w==
From: Thomas Gleixner <tglx@kernel.org>
To: Samuel Wu <wusamuel@google.com>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, Samuel Wu
 <wusamuel@google.com>, kernel-team@android.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is
 imminent
In-Reply-To: <20261201061304.2825419-6-wusamuel@google.com>
References: <20261201061304.2825419-6-wusamuel@google.com>
Date: Sun, 06 Dec 2026 19:59:27 +0100
Message-ID: <87ik16kzg0.ffs@fw13>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Samuel!

On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
>   alarmtimer: Bound wakeup source timeout on suspend abort
>   alarmtimer: Extract alarmtimer_get_next_delta() helper
>   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
>   alarmtimer: Hold wakeup source on resume for imminent alarms

I've applied the lot on top of other changes which fiddle in the same
area. So I had to adapt them. Can you please double check whether I got
that right?

Thanks,

        tglx
