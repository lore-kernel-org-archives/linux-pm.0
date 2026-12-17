Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521908;
	b=g2XcZ5lBaFDgvQoBtAM4yIEu4nQ+3b1UEhFLqjiwQluMM0YGnDMwYNOVYDAOregN2sM+
	 ojhFCCWWGVr9SO3bdGb5QVEGtIhmh81dMQUlwT/4vxf4EWsDdrkf0qpENMPSOmKG8S4j6
	 ioJemLQfHq/ksW1sK2Jya+iXz885LMWpH5VYOHtRtHvDrWKLgAWNVCqW9OmblXUocRuZg
	 EnA89kt6+npQ/YPpgNT2jZVPc0B1nuyScfsNy7tfQF1p9VfsGntcWrrw47vMcgEAEgPtX
	 dqF0M4TTksxgsQM80cnBSNP88/HDJU+yaxODGEMY6X7JVtBn+8cRwCQu8GzIVsFbyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
	b=bH36jLtde4Cy4gVM6bM94Ahz5K0pUDjOCIqRJHgIAYcKATgMjYKoBmu+zgZTGdElxlw8
	 /q/xfiFVTimFB3IYORlrO4K1FIUfPBVsp2zz+SmiX0h+yFu49Y2/BCesgvPfVxjQyba5x
	 +rdKZU8skrpGwAgqPQzMpn0ZI+80G6Ufm9zs1hFO9Rp7c6SBT6voI/8XvvPMxH6COu2HN
	 fjwCSUKobnqCqkE/Cp88eQVi+CYz66hGWXF2+6xgbN7ptRbgIMXx6WQ1rS419GdFHhLpn
	 7pwKg01S/YEVdOmYnq1npDiUWi6SBEHwZsiEPhmkOY5/mIwnes9+g3yewj38wC1Z8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQwd0iA;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D879A606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 15:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D879A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQwd0iA
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04f61282dso4437105ad.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521907; x=1798126707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
        b=IEQwd0iArTIzYLLvsXp0S4fnRIOyr2ODIBmUKyNLDXD5dYLgSU3IAw7cHKejWESzc6
         UJ61a5gvi0edACqebISny4wJ7SufPByweOsERiiNsqW0/n3EtfuvrH22QFyjSArI6hGT
         4lVjGfWFBv5VL1NctRJgmu+BddIfSiD3HfcIsJcJE6ysdN195gvrTaIWPhwv/lzuMoNH
         yliADwwsmAUsIwlnipIrEDrGiWwokfXs0nHPtkwmhRvbveYSD4/iqTjBEM1yABGH4brE
         ZKyrsBVjJ/Nne1dYCzT5cp6pYD7xEVQhkOUJQRZMWnLBYAsGwkYe8mgv6x97dVcOzk3q
         4Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521907; x=1798126707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
        b=KCyMbFopaY6EtNPSrDQMaPt4VoaCXf1yVmAh33L5HpEKgQBJUAtbyO5+U0iXAuiw+8
         UEfb7fsfGcOWkAtq/QY560C0tvJmSmJnCtyEbTmMu7M/BAUOfKr3ZHU0p+MiGTKB/Dyw
         LygmqJopYGtJo+c3rRzQyCmhLZBkFy3dErVh0N99bcDk2DdG+2elN3zOI3aGO+WGmWhH
         DzleS11kSyqq8+2OxM9IwUSXpLS+XcX1lRCdaqx0ykTs3szX7ntqz5idNaE8sSBAd2AL
         d8S8q/Jo0MowoFFaRlbZOm16R90xZOA47S1uyt4sW8XYyKd6Eta0Mz1G10VMeWbZaOF6
         y8Ag==
X-Forwarded-Encrypted: i=1; AL+hErFnUFN19Qfh+8FO/9cLueH54LKE5xO5eTnRsErDiH4fR07AJC75A7oq94XaEnh+FsnhSzKU9qo/5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRWUAUD6Wznlqm/RO2xo8RReJPXo8D65Rofqaw0TMJBY7iVLE9
	7iK85eCFGUt9wBt+K0KbLcGOtYh62sPVAHhWNAihZRwqJUPhMpQ0Rr6PGRgvGipU
X-Gm-Gg: AZFdTZcbr3SjDdLlasP0Ui6oQpI0/3VrotbWjGUNkNAoOj4fGmu0YMPC6pLOTCh0kGy
	OOBKXnhEC3EluPc3D/cGwagbJWo6iYZURSLfU6Pj5ZdeME9LrNHeMmHBA5lEy069QmeiO9/VDIi
	s1dSWWZ3YI1Bu/GbaxHhVQ2CgRPmbmnbIH4i9BfcEzFQbrYSwh20PRW68nGhjtaNQ2P5y99Y7Ci
	KXsCZqME4x0g+4ry0EEQjoXQeawN5dzdXvAFfz7jCzvY7nN4JJdIk+ebRbYNXSb05zdQmpiR89J
	8t2brPT/gHVbDmDo42f4PqrgJVPvzdNrcsNcNlntzcDBwh6ZpU4jqv1yCudaj+aKdfM+c0Q9282
	OBua3Y/DY5FVKjf/18XeKD+wbu3tw6T49hgbxVCmU6neuV9k5fFt43kJty4CzOzEN//mshWQUXM
	koLCuAS4zCKerLIkXZwEsI1cisWOtppSKrpM65OAlvHGqgQX6IpxRdbByD/o4cK0J3h6lJwrQPl
	PGgs4zSKrXr8T2bjRn9kwXGxrt1JSyTyxRUUF9Ecqflbqj5OGiyUMCmvqaz7HRur9oiWxB0tcWl
	vu78EjM78Fix7fF4xarln+wqE/g5cwuUDODpVBWrCS9k1TkMe1LdSkHhNDK2Tp9Xp/DtYK9HGtG
	heyZq7oiAKU2HWMyOfV1Eamv1FXXN
X-Received: by 2002:a17:902:ecc8:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f548eb86b7mr21667505ad.10.1797521907095;
        Thu, 17 Dec 2026 07:38:27 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm75897025ad.16.2026.12.17.07.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:38:26 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: vincent.guittot@linaro.org
Cc: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
Date: Thu, 17 Dec 2026 23:38:19 +0800
Message-ID: <20261217153818.762639-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211141119.1442608-8-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-8-vincent.guittot@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 03:11:05PM +0100, Vincent Guittot wrote:
> Add a new level for selecting CPU when select_task_rq_fair() fails to find
> an idle CPU. This last level compares the min slice to select a CPU where
> the task could run 1st.

Looking at the new rank, the busy-CPU case is still rebased into the core
tier:

	} else if (fits > 0 && task_slice < get_rq_min_slice(cpu_rq(cpu))) {
		fits = ASYM_BUSY_THREAD_FITS;		/* -2 */
	...
	if (preferred_core)
		fits += ASYM_IDLE_CORE_BIAS;		/* -4 -> ASYM_BUSY_FITS -6 */

An idle sibling on the same partially-busy core ranks
ASYM_IDLE_THREAD_FITS (-3): choose_idle_cpu() is true for it, fits > 0,
and preferred_core is false because its sibling is busy.

So with has_idle_cores set, a CPU that is busy running a longer slice can
outrank its own idle SMT sibling (-6 < -3). The wakee then preempts the
long-slice task while the sibling stays idle, which reads backwards next
to the comment above the rebase ("an idle core is always given priority
over (partially) busy core") and to the commit text that this level is
used when no idle CPU was found.

The case I can build is has_idle_cores set for the LLC domain while the
fully idle core is outside the task's cpus_ptr (or does not fit), and the
partially-busy core in the mask has a fitting CPU running a longer slice.
There the idle sibling is never ranked best. I might be missing a guard
that rules this out, but choose_idle_cpu() is the only gate and it is
false for the busy CPU.

Would keeping ASYM_BUSY_THREAD_FITS out of the rebase (thread tier, no
BIAS) be closer to the intent? It would still beat ASYM_IDLE_THREAD_MISFIT
but lose to a real idle CPU.
