Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953386;
	b=gbTVZolNwNVJQsOY8bQad4bkrXc8yfDpTWXjYus4+ZrdwFE/m9hN2JivpIeZUqEHu2pX
	 IIVl9kWmVVhJr5zm+gcYqxN56zIH1ANgxFWVfvjdczkhp2S1BmwJILcLN+C6K3XIJAIOu
	 WkhU7iw/GxtUZMGwPhfajxcIipz6scNCF+aov+7eGBvnxMHLGVihAKOrgMGTDnSgyPB05
	 dqx97uCV/DBOh9OBsXMqceX8LbIXYKjvJzQT2TAiGRRgyaIxTGE02BI+8IxlfkHaPoCoC
	 we/KHqJfKraUaV4vpfrio/FztddsIn4FYRRjM399Uv9yWl7E5vI+WZBfl6JClzIpsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
	b=IpD6kRSQPzEceNO9D3cvB3ZVVIJti0RF4x09tTrgbD2XScpEfcoptGEJGguiGm6engBb
	 FDuBGsoSZ77dWnU8QdMhTcvRD8C+JO0mNSUxV4sTicjMZ2aeX60jOHSrZHORgbVV6RTVk
	 Aw5X8WNuf+8Vb8o8HPpvYxl9jvSH+E1oCz5GANbO/Wlkyxls6CheOTEyTVlV4RW3Lg5u8
	 gpGfP44MUvMED2LFpAoNLP2ipxILUSsC8K1N0UlNo6f4/8hLffD7ocoYlJFiasAiyK/XW
	 12ghCXnEcaqoQWzDpA6ae694D9C38/OkMaRyC6mQi2FvegiBUrFjgGY3cDnqWeN4C4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jglow.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyzl0yQF;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654A8606A31A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jglow.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyzl0yQF
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso1111048a12.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 07:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797953385; x=1798558185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
        b=cyzl0yQFkky/nLA0nU7hVupmW+cquKyAodcOgAFe6A40KKrI2UMdMBlRbbGb3e8+fk
         Ql5aHB+NO0/E3WZcQ/GITSNAM+e5q0ZtEWmtt57WrpGGKRLguxZhkrE0p0KDgplSRPx/
         DYQxGdK5hjNXkOZk3R2LSWDaSl891xgY30orcXoqDyYIcZY8Ug+QrpzTiHYwAAwiAhlq
         wVNRYxyafiWcOgirjyx9jgQnUzXLBdrSjtMxYZJi/fY7L4OQsNFPOp2qgJYtv0SprjTU
         I1fXIl3fL2euE05HtzagFEp4SUET2scj4qjSWdUAKij6PMSAZDl3Ws7Fq/0WZfKYjszL
         BqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953385; x=1798558185;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
        b=eU45SIpPDx6OAKZMPXQaxGq1hiIeHR1GEXxv93VO9VBAQNJe2RvdmIoTy1nlhY9gag
         loY/BJGGXZYnKitVRxDOq8TiMLhRpPCn3WBTUCwTcKEx61SirWKuBGvikWloitlX+S3U
         LkiMbSOGef4TlzvyWDfwkotSEAiydBvrKZ9JW4I4ZAP0xcUVZz9VYvVLVSviR26rSutN
         fQ3QVVqzOGo2+XU1IwasFh039/+Wrdgiq6HNS+WLuKzpzxBP1Wu8JeV0uOJb6IPsGVQ5
         +Smz/3j2haePb1ZvD2pGNCXcnKyqnTylwhHKZ7Hh1K0Y1hh+lLbWKhMSY6u3G83lj6lN
         i6FA==
X-Forwarded-Encrypted: i=1; AL+hErEwNmt0cnfRLWvZPW8FI7xATpmA1Ds1Eek+DT+xqeS/Ej+MU5HXe4L/8RTaom7wFz6qQ2NeGFiYqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpxcDurZWuGwyTyr6rvHx0jTPH8fKYu+wo1a2MKlI3hiUVikM9
	MAJ9YGysHtzxsNGfrPYEExxAc3c0+Jm45KFfVHqS+aceMQ8HNymXW25s42+GBt1EGSM8ktdS4f8
	+Tg==
X-Received: from edcmr17.prod.google.com ([2002:a05:6402:cd11:b0:6ba:be12:6cc4])
 (user=jglow job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2b92:b0:6d1:34e5:37d0
 with SMTP id 4fb4d7f45d1cf-6d2672331e8mr2301325a12.19.1797953384521; Tue, 22
 Dec 2026 07:29:44 -0800 (PST)
Date: Tue, 22 Dec 2026 15:29:30 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222152931.4063677-1-jglow@google.com>
Subject: [BUG] pmdomain: core: Overlapping runtime suspends can leave a domain on
From: "=?UTF-8?q?Jakub=20G=C5=82owacki?=" <jglow@google.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Brian Norris <briannorris@chromium.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ulf, Rafael,

We've seen this on multiple Google Pixel phones: a shared power domain
stays on and wastes power after its last two devices runtime-suspend.
Both drivers drop their last reference and both suspends succeed. On an
arm64 development board for another Pixel platform, a two-device stress
test reproduced the problem in 337 out of 3,000 rounds.

The problem seems to be when genpd checks the state of the other devices
belonging to the same domain. genpd_runtime_suspend() calls
genpd_power_off() while the caller is still RPM_SUSPENDING. That's why
one_dev_on allows for one device that hasn't finished suspending yet.

Suppose A and B are the only devices in the domain:

  A                                  B
  RPM_SUSPENDING
  genpd_power_off() sees B active
  drops the domain lock
                                     RPM_SUSPENDING
                                     genpd_power_off() sees A suspending
                                     drops the domain lock
                                     RPM_SUSPENDED
  RPM_SUSPENDED

The domain lock serializes the two checks, but B can take the lock
before rpm_suspend() sets A's status to RPM_SUSPENDED. Neither check
can power off the domain, and once both devices are suspended there's
nothing to trigger another check. The domain can stay on until the
next resume/suspend cycle.

I reproduced this on the next branch of the pmdomain tree
(c27fbf5a02c3).
I've included the KUnit reproducer in a reply to this email. It first
checks that the domain powers off when the two devices suspend in
sequence. Then two workers on separate CPUs each call
pm_runtime_put_sync() on their own device. The test waits for both
puts and any pending domain power-off work before checking the result.

The test is timing-dependent, but I hit the race in all ten runs on
QEMU with four vCPUs, between rounds 3 and 21.

In each failure both pm_runtime_put_sync() calls succeeded and both
devices reached RPM_SUSPENDED. In five separate instrumented runs, I
confirmed that both calls to genpd_power_off() counted two devices as
not yet suspended in the failing round.

I tried queuing work in genpd to wait for the suspends to finish and
retry power-off. With that change, all ten runs completed 2,000 rounds
without failure. That still leaves genpd scanning its device list,
though. The domain lock protects the list, not the runtime PM state
of the devices on it.

A PM domain provider can't rely on matching ->runtime_suspend() and
->runtime_resume() calls to track which devices are active, as the
runtime PM status can also change through pm_runtime_set_active()
and pm_runtime_set_suspended(). genpd instead checks
pm_runtime_suspended() for each device in the domain, but as the
example above shows, even correct reads can miss the last suspend.

ACPI, for comparison, keeps a reference count for each shared power
resource (drivers/acpi/power.c), so it doesn't need to inspect the
runtime PM state of other devices to determine when the resource
can be turned off.

Would it make sense for the runtime PM core to notify interested PM
domain providers of transitions in and out of RPM_SUSPENDED, or
would you prefer to keep this entirely within genpd?

I used an AI coding assistant to write and test the reproducer, and
draft this report.

Thanks,
Jakub
