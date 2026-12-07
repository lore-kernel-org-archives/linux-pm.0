Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603667;
	b=0ubiLv790cETftDtIC0nhFMiSPJE74i4GmDRllC6M1cxcx4z2AdD2sw/dEKE23rL/DpC
	 itFqN/hC/yaNjBD6vYAySNb8iEdRQUC4Ll9OQytVzZuSjesbgQruPZUn4s/fbW7PAKhtd
	 zf1NumwDja8092wqCTByx7IAAazrkKunukWXX6r4Zw2nftdQSWmGiDUCADai92zfj9h4X
	 w3LaXgq7R/n4SdB39CcduI7fiNM6GGhlXgq8hzno5hFhgpEDUBsULnJOjLa+adGb0xe/h
	 oAMr3C9mJX4mLxrFGwBNcLW6xh8zU+sZGU4X+tsbm4GQmHVlh0HZRL92cwo820koKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
	b=J5wKyiaCsDaq3CRgcLYp1QTC9y1HtVFeXdv3PJsocw8fL/ZcdvLSk8VrzzLSBj9V0MkF
	 ejVwaglg3atINp0LSdDHbkR8BRM82IBPtb9h6gIysmzkI2egiW3g22Fk9ICEpqV0lX+vJ
	 vX16ahuA3VIZJ0JbsezbC2/w5ASRbS4yz1Sj1S4d6WdcXtwBF60sHASLVF6x7DGiZNzO1
	 YvK1yYkdP1VpUlH7uJQUVV1GXjYdA/et0DRtTIxhbBAErAR2IS2iHGelr3mWK0BUcY1z5
	 8FxqSjNM87gt5KxwO/X1uEJUDAeO+4CemdrQzlgXyYVPWaLEJKt/yLReu84grwJPhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGaezspL;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698F9606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 00:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGaezspL
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8628955a085so3471867a34.3
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 16:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603666; x=1797208466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
        b=gGaezspLSd7tYFiKUPnVO5iXTa+/hI61ZMxRGawM6oPtHAN0Wn0HXgw+G4e8wJdfnd
         UgVeQ0X7G3Ysk3expQhD7cKAMWgTdHKYV6zkI3T34NlGDKfgW6IQ4qhBXxVctOJDIZGJ
         EAcg/xdp9ZsrxvQVjdm7fSwcUt1sbKNS+CqjdeuKkr882m7AlteU0q1mldAS/ZHg7XyP
         RuPngGpXjo9anKqC2wqtvfZ3Vr6+zVzz4ocZPMPw0sjgOT35xzyWLBwTO9XmU1eIeXwJ
         dDBq+P7zFA8A5/eUJ4Ti8AISX0Q8y6FQmwuUNz1Zg7963P8pt2WCt3NOibcrSQSkXGqb
         mVgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603666; x=1797208466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
        b=lrCYvSWgJ48s/qOWl3Lt3l7vJBIvbx7eFEfo+Y6DooxSanYCTLC3YZgtq14Nh3lWhb
         NhuQ716Dkj1wWJSPStD8pxYRqZyJG5d7bo/sZXtnzQE+rrdxD8LsyBK2B0RcFKPFBy1s
         i4dntT+tPLl4qjWWuTP4FnDMfh8Sv/5rZXCSFnRmd/F7vjw0vb4+xgZXgPo8iYuCJzXM
         ZRFUj9RhhJb4ltWoS+0YtlWakl8L0mZfupF9DIs0+2NyH+qPdgYIVVZMOiykdZuBXljy
         axwmG+bWM11kEHEcLzMdQQJZrjfggvWYNZZfP/bnviljo5JaRUBYh4nGWCvislTXREE4
         0oIw==
X-Forwarded-Encrypted: i=1; AL+hErFMFWJXxXD3H9NU2KLCTQ+zuzXhEZTEydpuXP90GGioLMYoFQBBQd/kSw4zsl3Mp2avyLKOxwHbrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0o5UKKDLrNhMBH+JuYAvYBfecru29OYaX1TiR/U17Uida2a+h
	Vaeg5RRKJXvI75UjRo++54MDvK9EGTHhWA3632Fp7ta4JqLlxO/KO9Rbqw+mHToyaGayIwwcBWC
	XxXSBRvnAyQ==
X-Received: from oatm22-n2.prod.google.com ([2002:a05:687c:4496:20b0:49e:13a7:3e26])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:5d03:b0:4ae:20:440a
 with SMTP id 586e51a60fabf-4e3d67ff2camr7330961fac.26.1796603666207; Sun, 06
 Dec 2026 16:34:26 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:24 -0800
In-Reply-To: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172221.3910807-1-irogers@google.com> <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003424.551225-1-irogers@google.com>
Subject: Re: [PATCH] power: supply: ab8500_fg: Put kobject and wait for
 release on sysfs exit
From: Ian Rogers <irogers@google.com>
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Thanks for the review! Please hold off on applying this -- Danilo and
Greg asked that the kobj_type::release follow-ups wait until v7.5-rc1
to avoid conflicts with driver-core-next, and Greg also raised concerns
about using wait_for_completion() for kobject teardown without testing
on hardware [1]. I'm withdrawing this for now and will revisit a cleaner
approach after v7.5-rc1.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
