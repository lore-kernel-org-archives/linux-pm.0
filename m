Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530773;
	b=deycZVwDA53P9CSOluEnYVvGIHadO7r+Ds5PKWz5wXKAqJsgWddvW5sHyeWVNRC0fWzW
	 CoF1J6NVJ/BrwMiVzR64vg029aBYtBKtWXYGI9708Ck9M/J6qqkU7nMLcqkSR6F+B1o2I
	 1eP4/Rym5l6WYxOYLQ5gGdoJl/n+A4AT+sbqV601Rykr3bBgZ32EXqiNOi98/tP2SkfCk
	 D62YmHbzjMRIRAqUD+k0Nm77Byz8zYb14YGWLzBzjbb9OssW1QQjF8K75wLfaU2ctrCko
	 9jWRXSbxXCwORSP+Clu65IMQXY5D+Pix5LlyAtiLGnwR5nN75zVUptZvYb64LzrlU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
	b=lTidg1Dm5HTjy/1/Ar2ood9P7FlgM7UOAqG+IQyrATBx74+bs5jIW54Fjow9qVGW7gXb
	 LF5wJ3JDnFV2/0ggDrVRrEw59LqZjcZvcykOdFyjxay0Qb4olUGlI9Tu2Xrpv66hH6UFU
	 VEyDdGHosUPyJBDrJ1P9LT8a455rG8Nh/puUrvey12t8MCx5viptOLaIVK4eTRNJ5ddBy
	 HY+uAAoQM1qwKDxJEthy8wbFeD2ffnlWGB9ch/2Sg/LZhsrRzB7JCSewasHu3+GfJ3Um4
	 grvNYc2DSnvNrSnB7Ll62R0lkiI9TjhP2rf5u7NtUWV9UyoqsmdnsRbAm7HOYLYHhmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8F0606A338
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 18:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8F0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso977977a12.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530772; x=1798135572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=OOMaMBZOPSxngmLPFHumfBSpSli+wfNwBv11AlRygJoCtfQMZyAARWeqK++72VrBwH
         mX5ysuyrHirD/2zOhWGo7UEJFKvd6UuvZClZRLedhZEt2aXANMo2KJOoGtN/q6IKwGpk
         NM7Vy39jHG9QPXwrYUd6S8QvYb2FEIjkNpklw+GqTrLWsRw0km2xxVhEI8meTmoKCcxg
         xTcVCHycAjC7fLLvCtPyfrLoHpxu0h2qXy0n0PTdAgDSJ44mov1H6oalBRqy/GnlYaaW
         CEy2duoYaGOjANejmzZ/sK5qYgZAHKkmIFG6f1klAbtcRkOExGse9YI6QszkI6FJsbDq
         gRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530772; x=1798135572;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=Ben0RexJ7l1eoao+bWloiXiIxQpm7mchAhIoeKQfchHh7u77hF7Cb+FTJwfJavJsF6
         6ngwxfjZSXguygn+fe/xTadRPU77f/v7TmfvFE8RWxhl1dG1Q1fYGJ+8sOXGKEm/d7jy
         7eiFDEOzRwHPIA7uFXmQvgXDvuFy8pCXVL62Vguk03evEo1brlnlvAllfV+iSBIo5bo0
         zfOvARKZgOTYW5S4hf+uXxRVRyXHTTvOuT3Yuqaey3Zc3rPqojzouoBczw8GUXWpgBOc
         gQ5xHXTBryG5s6FMfhaOV9g2frFcbkwHqgqlfvZdHVLRmMh9C2bM1c5OVHCrLYSfhCFb
         MHug==
X-Forwarded-Encrypted: i=1; AL+hErGW1t7vp3xhghdkkUagEDYJOVnWJG5JOw5bcywxSJjhCPqt9JLcAgz4UPf7fgBXB66hOhGnJUjR6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBu/8tgo8qXv5bhLkxm/0xs1vfL/q+dRI3zzwUn6dRGM4e6aVS
	mvQlgFPP2qf5U4l3O1BGcfpH0351DITVyvWGY9eesKZV/xKBYzmTyMyg9M1sc0SEdYPI7xKKWdR
	Zx/PvyPFDgpzQqAx0yJHzGYY7Y1G0CE2Haw==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
