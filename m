Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363307;
	b=JA89xPDCJA4rN24Dbrx6M38s+dAnA7OHAdkJS5bxSMCBIULeftB+3gXOJ0b/YhnVOy2U
	 9WmuP/xwim2CPybY4cUyOHIjOz4mxtiG8vICEdjG2+Xu4tJLtOL33G0pd1GmEfW3p7cHq
	 NIduQDE00P0nyUDVy0ZcX1pmqGEa7rOB03Duf/2yTq90QWV43aMC5fEgAuveouwJgSd21
	 uGk0+OTU/9Gw7dlucvrHQMT/UhGW7bLSvSZr41rtmDWY7isoKd/oVJsOnwa/NCgzzwHbW
	 9tElSC+kg8U/Qhmam6M31lfkm3B3OiCyhEmrLGGdMkwefHZRr3/0T9aI8IlSzAGE/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=;
	b=gkwYlZ6W1kj5Eb2KSuDFx0/Q16T16EdKuqhNDow2qPBPWddHTAPSTtLm6YK9Z/EqJVxA
	 CfXBtD9Jjm2mmBlzfmGbztfsOsGLgPy7oD1i8jCiigXfGlPgRBYS8oRfTS+s5ySZ9CyIq
	 CoOpCByobB6WnfLbOSlvdrMOgESdO0KZoNafuDYfmeWeSFKVF+M2H9MfUlbdVhlJgwima
	 Nj5HEUBY6+DFoonj4GG4/sBOnkw3tC3abmYPL/jFnLXpcDr6ivfY0sphRT0frWDIC4RkA
	 YHWkOaRegxOknrls87QenA4CSIFPL/oWkc7b1zdWMjcZFeKS30/5XZt7Eml1duNZC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M1JqDFuP;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB01606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M1JqDFuP
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so825794b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 11:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363306; x=1797968106; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=;
        b=M1JqDFuPKnkW5gyXrArsVe6lqEgw8kS7Yc/BJOE9TAycSxobVq8dKS5LUU6zYgmQUa
         IsHsaOg0CEBP+zBP1S39J0wWp46lhr3jroWOrCu0nwoTOgttvddX5EVXoT+F5wU94ODo
         EDKKFQPR+ocfJdeHeO7rjohmet38IXAmYwoAV9rSkB5d/qX9r70YjURSnzuIA44oxSJZ
         e7ubTPdJ7zLGIZiUVX0Sv9l5ThU4At7PG1ECu3iZYP7sQKYKNRXTWZKsQ7xLwvClAKEI
         zq7TDMJr/YmPLcIoAfxYD78MxqTFX72+Sx08/QAMwbVahFn9JrI8DOBsR7tLYYvFYY//
         a0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363306; x=1797968106;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPqYt+fkdqp2t1is38vA4yBE+GxDT3YKopbHJzu4yK0=;
        b=nVCClqBRZwHwLR7oB54hZOIS/cB42qrWFJ/JbL72/mxDVjpjDLUQGPP3QvPvlZZ8sE
         zxkH0m5AqKpUHvcvHbGJagTjvk6EvixWsPhJii92pjm8WiCAy6yBlg0zEAXHifTwhgpk
         eZFPpgU1OyhJ3psg3uqGs09ajIxe/kgVKizUfRfh6lW19/Aaioaq5J46RwoUTuUdRkRS
         f7WvyrLFWq1tovZTUn1EHkXRR+OBiMWzlp0Kt1se7BD6r1wQcOZD1VQN2TnFg8vBzhef
         J1SXobUbuH92cSNzO4GouSVrl9G8BGJyspfq8bcgGreCh4V9rrC9e/ipIOXc6qBQg+FD
         FZ7g==
X-Forwarded-Encrypted: i=1; AL+hErFW6PUdHAC4b3Gt9AmFveHNKRIyyfPNE2Y3qIewF2KZt87uxakxu6GQvOkiAaGNo9/zzWurYfpHWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp4gPMPLO7tqsdfv7s/RonbMuOmCPx+XNPLctpZI00cAXjU32e
	ttCmBzf8WfnRozoPVK8JJt2kEAVhP/1Rmm6tyeMhwBUyZVlFVbluj3EooORdONrhYgQlNB54Vw2
	X+znu
X-Gm-Gg: AZFdTZcmGb0nC4pz/8eKIOcmLfxakfGGQP3IJd8BYhLzSQDaV0M8MR2wg+KPu2E4vZC
	8C3ozv8XiU+dq8HvCFaPp8Gx++CsI98VO8yqhJ8NIvW78njMplBS4oomBUAzG+gpffBbQ03HgtT
	raWr9sqqt73VJPM8vARjiAZ7YxGxV5+XAQj1sDnZA17kxJ6Z9E65qtwNNw7ciotXSYsz4mb6l1H
	byfY/bvr07XTHgoGn8dTFGYe+7IlNJSdOr7x6ALhWUK4VMQmhFPznbEEgTckG3n/2UnWbAnWnJr
	F/teyGjREBG3oK7ojkIViMHuJET9lgn3gqmduVD8GOdl7HPTd6+Ig9W1nhAgpJUolvhwrmc84/h
	8WXTvXJHAjpcOLs4e4b4pg7sqLwuB4DAqeTWXNSFBfw1x3+CnBvHsGy+wuSYVSSttLWmaLMJTRE
	/BT68WPYq/Aag8UqMM4/JnViIKQWm/wm7ys4YggeBJsvfYFTJjgRVz5BIiglV9PfdjpqycMFLc5
	+C7HINLepsr4QbE+Xe0HUNB2huFphOHB4B5jzvCX8UmIpl86HIQ6PTbSeGUlLAN/uH8quPY9yYP
	6Eu34S9OFcxzKzVqSFTQGZBYw7qyrr2HbWFfaQ4ibi2bJCc=
X-Received: by 2002:a17:90b:4fd0:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b9460640c1mr431052a91.10.1797363305997;
        Tue, 15 Dec 2026 11:35:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfc4c0sm26771245ad.72.2026.12.15.11.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:05 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Subject: [PATCH 0/3] pmdomain: Support devices suspended in retention
Date: Tue, 15 Dec 2026 11:34:52 -0800
Message-Id: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFyWIWsC/y2NQQ6CMBBFr9LM2jGUFEm4imFRhhHHSFvbQkwId
 7eKy5e8//4GiaNwgk5tEHmVJN4V0CcFdLduYpSxMNRVfdG1Nph9EMJnmHFiF0aMnNnlssLG2Kq
 loRnJEJR9iHyT96997Q9Oy/Bgyt/g34j8WsppPjQYbGIkP8+SO7W2Z4ORNPT7/gH+fQ3wqQAAA
 A==
X-Change-ID: 20261214-topic-lpm-genpd-retention-54a07cb5dc4c
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2320; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=PmmIsB1Yyly+MsmvOYw1PM8Top72ap0wlZFizH9dcMs=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZoIsN2+moVxarlvRs5vUrVd0fRTLAM9veEc
 LLWFr8OjAuJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaAAKCRBZNxia0/vG
 ZRPjD/45xnS/n8EJN3myFYco7c9P71i6uxGmVwn0fWX0FCxgnU+lgK42IREZgEDz6ymylJgWEtX
 3FkgmBJPSDuuEaU4U356VDhsgRhY7xZTZ/dUOSy8DTv/ahfxRXk5RhIDzKksdCLlB+32tph1j5i
 yVVTCKNDzjrgajNWzu0B0r39+nb+84umA67fjLNbzdY3DKkm66uUcb8jLYpocRm5QqTcBZpy2R3
 ouHxAxL/dnP/v3i6n/dZlXQI9xVIL/0sko2ZWcdzxa3Aux57Bnu9ZRYw3uxxnmoZpab8+Na74kh
 rUlEUsQDdk3lCVnqUtwJOtmWCec5PHvA2x87w1LM4HjmQ8a0bIkeun84cgIjVeEJMDbmdHJXx62
 YRZeVU1cfw7i2N3ZOzVFeAuL+DLl5SIZAej3QIpKrn1uSGc+mrFG8f6z1OYrkZcqZgmcuSusTLd
 BWQlQBPoUKsjIEwyqPRoxih4KWUxdtug0eEL69jDxCENmOC6uLlL9/ZXMr1AyklXeWBmX7HNu6F
 t4BGtw47tL4CUB2+vBo6LHFWgt5CWENTPakOxxRpIYB6gjfnk1mvzbw6q6IrSQW8d5rg+jXcjvH
 lO2blV2LXzHUcfEQE8zH0868zQiyxC3ldwmYhQfO2OwGB2+yD9gNC2Qn2BJZGRrU0nUTFbDE5CB
 ebD7qCdWWoMgsnw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

genpd treats a device suspended with dev_pm_genpd_suspend() as off, even
when it only entered a retention state. For CPUs in s2idle with PSCI OSI
mode, this lets genpd select a power-off domain state while a CPU below
it is still in retention. The firmware should reject that composite state
(and it does on TI SoCs), and the CPU then retries it until wakeup.

This series lets genpd know which domain states keep the power, and which
devices are suspended in retention, and limits the domains above such a
device to retention states.

This can be hit today when the deepest CPU idle state is a retention
state, and more easily with my PSCI series [1] that lets all CPU idle
states use the domain-aware s2idle callback: for example when the CPU's
power-down state is disabled through sysfs, or excluded by the QoS limit
while a domain state is not. There is no build dependency between the two
series, but this one keeps [1] from hitting that case.

[1] https://lore.kernel.org/r/20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com

---
To: Ulf Hansson <ulfh@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>

---
Kevin Hilman (TI) (3):
      pmdomain: core: Add support for devices suspended in retention
      firmware: psci: Make psci_power_state_loses_context() available
      cpuidle: psci: Tell genpd when a CPU suspends in retention

 drivers/cpuidle/cpuidle-psci-domain.c | 14 +++++++++++++-
 drivers/cpuidle/cpuidle-psci.c        | 16 ++++++++++++----
 drivers/firmware/psci/psci.c          |  2 +-
 drivers/pmdomain/core.c               | 64 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/pm_domain.h             | 17 +++++++++++++++++
 include/linux/psci.h                  |  1 +
 6 files changed, 104 insertions(+), 10 deletions(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261214-topic-lpm-genpd-retention-54a07cb5dc4c

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

