Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537473;
	b=sg+xzX0dh9G1xlQk1burUFXW8biDR4WV5nt/85xufdqtsM71d0SGq4oEjUdnuRDR5y/1
	 6JtllMm7/zWqfclWThApkvp4vVUpFxiGE3eNY8I+rj6WC9u/qHSrn7f+XzfSolhOIK3uD
	 TDUlew1JPPfijrRm4BNAvR31rwe+dYbnAxm355WethnthZJcLo4ZoQ/spZj9LQxovE66w
	 M2SXitP4y8O48rxye7Ly7XOiZQ73ew5GrCOSzZtKcZZwhif9HPSvVAyu6TylPjYJ64EVm
	 fkzJp/FAWuWy/8PSeSXrTPMBcSZnAWrwCFN8yXeNbWysrrk85sbGpnsihxvjXrdxqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
	b=Xc4sm7yYIDG2seyp8DD62rd7I1O/bFjimec3QOgze1gUGW34TyPdFe6IyGtG71nPrAK5
	 k76aKKA4jEhLbhcrRNUvpX7rB3TE8T02g/yDI42BjWR2bqqR9i999Ml/wNOHJHgr7BYQ3
	 521jZKa4iIcgGDfiSxTSgy2dQvfWRjEQvk7Q3BxOU6Xz02gUX7N5umtgS3JZ/v5SpbyrE
	 GUX/GxSQCoiCO3C8ecchQfRQqzcVL22w/0w2V9joIiGgtpLuZiqPUombBi/9HTT50AnB7
	 LBYPRGyaDfd87UFUU32b2G+XuuAL+3KtELEb0/heYWfzVGU3RGQv3lmSQeN4FWe22KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B51C606A323
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B51C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so344595a34.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=vQcg26Tn5r93AzolL5glO6xa2zr4kynr/GGwltj4f07tRjMqwdqm/SiLEmxCmTtnuq
         QTwl3m7SZ5f1leTzAP0s3m81XnQ9XPdh3vQY2j3borR04wAytC3IZe3pZP2hf8OzycC9
         MPNfpCYmG2CPf8t2me7HXRIAckIeVd2vDiaVzE0xcQN5mmBoVHK3Ybb0EFJw2weaphZe
         eSve/uWObyWh2oB8VYfR2scCYdjmoqgaAHCUqUmr6ptUU7RFGd1hwW+mEml17RPgPeC4
         pvDQAbytwawd0syS+cRBVEz+i0avQ5KEUOwOHh71TY2YkW/8tId8v/nhCPuEgKlogaiR
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=WEychX5mXHef2qFinenso//0+FX55VZ8rr82J61QioiQz/xMudzCm8IypwU+yWuvoz
         yV/6m8YjelCbhFceayr0nE8txxWDekyOIJ4flGWBX5lduVUBMnHKsJYwRkau6cwpnQR8
         W2fpegMvH4QPsKoAO9ELij6rvsYzYNYxcP/rTQJFciHwE97n8bd7tteYoz5pYnpaahEu
         Y8ni0XAhhyrZe1nLlc+jkenZmx2hA0ngax3Ko+hraxEaO22UtWAkDqH9qaKeTM7YNUg+
         G04jnsqX/2Imi+RGA8iCvl42g8lpHsB++LBtvGI3TPuGF7x+hciryQuAyDFuf4mnIAdm
         CiFw==
X-Forwarded-Encrypted: i=1; AL+hErHfgpv0536GND+p7mAaN9LGSFvVanahHBsh0ghCX74zG8dy/67q+cxBrs1CPO1jQwCTQla/NefMnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwXg4le+S6xGQjj8sZlXZBYc4EW4LYQum/pfy++qbmq5JtJ6T+
	3jSne9hEmJE5vvlHa11+hdPQf6xk7QxFMTOYF5PaSm05UIaePBihP9Cj
X-Gm-Gg: AZFdTZeaQZlpJxQ8YLApAdnbUpxX3/h07RyywoPioSqLZNn2I8AyXzvZoepdaHQN7KG
	B9EkfCSPgSF+/ytflU3pQOFRBpNQgkDaLHisIYHMKtr2UBbOu+YRCvXPXczj7w1KAL1JdagDGFn
	l5NswpOC6BPzch71Jvn7I0x6xF4W0og4pYHqQsWEc5QHEhc20AFJ9ZJ3Viyj0NmdgiA7boJVkQu
	Hxq0F+z9/CqpPcOOHSO1ubZWRiX6V48BNntPkpMYphZgCkBDn8dqbJFUL3VRyElawJhOxNA0Hpb
	PPqXJWrAddksr9NP285+qZTvxJNj8cec5L5W9h7PyWHdjxHsbdTweBaMcdTPC5L0mAIdXmbBKb4
	Aj5/kn4W7x5qJPIXHjdHrAZG/NUAX/tNaSzvPudjiVRX5o/35MZ8LmbtY80OwwowbnUKuTZM1bL
	kXAOIDynyb15PQqXmPyHWjT4HenD1RrSVp3E3LvkPzWxXu5bc5jCVYt68T6yGz1jkLp9yYIbb2f
	WCdqFjZE9XHVxqfCGbxZHQ69Ud9BwBCYyzVQmVmNLBJjseJCNt38ylPJoYWjLZwXzFqNJ0Tad/c
	viJ8TbgGyc4QOsER/pLgx4e1x5cw223vRwghr5cHbq8tIRB9x7bnmlDM++4AL9YSIX0=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

