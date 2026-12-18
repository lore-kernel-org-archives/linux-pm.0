Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615476;
	b=o9xpHnB1VjTspGGt8h0rOrc6d44DFS28eJpDZs3X9MZ5reuUjzEZKSmRPDyzV6MLUsTm
	 1EMImIRFS4rUZH6DfVxMwbL2tDCTNvPV6hOhG7FeDhJ/jZGiO6LxIlKQMwjJ9kSkvXU/a
	 4qWQLHEywURENe78t8DpoKt56gjc5dq1HQ7G8cKJj/RQSG+pvT2Ni+PWC/3N+Jhg3PYP1
	 C6ZsHf5nlP5fCrVYL9YOUlND0e7xoy7GIFsgMVkNYCOfF6f/x/B4xjkZ/E2+TQeRA0A8d
	 Et7b1dF3noXl6Z5R3PfS0L2zD4ONWqhP+WLOOeQdWNw1NV6Oi+2ipJ9gThEYpHeZ1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
	b=qqmPg2HAO/5fr+P01S5dcpcE7ZKLxXUt1n/CFB7MODH90037wREyirRq/zCLQPvD2pdc
	 4H9BE/uGBSLXzLmegCe+gkEs6suZ02vV+bsVI41CTOEomDbBxmfiRwfVcQR+vRUMQo7/Y
	 wMWjhdMDtK/TNeGajo7ZZjHYtqyeTkEEyo2yLTrGatpbzh8kZ2RCEBZBfluUycA4Visn5
	 rrT9C5ttjXbeQHQAPTaNBA1uZvM22RYRGp6DYf4/rLXNcFVm9InatpHOpNgnL2zmLtVZ2
	 I7ThgJC85Dksb1y/CODkvtFJlhn5rt28M238YBzKu8Z5zp/Lojy8veCupKTYOe6HN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9213606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9213606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-6f9b24c99b6so696922eaf.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615475; x=1798220275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=QmJZmUaAsZHV+zz/LAx5y/fa4shL0ynNd6J2d/jjQsNM4A7MRh97P+X0kK5QQzcRyU
         3a6a74EKh13iDuuRKkv6jRTZLjie4nzLvLAPw60rUPWEhAzVaNhvRxi6Oiwnig+x0qVX
         blByUknMi85wNXzoBwZXpSruAlFLRKkmbBOoOoYdk57Rxq7g0R3Zfw3vAJxEQ4CiP3zh
         HdKj+sWrHld3RYZ3df6GK5soqCE3dEptbu4wxHUoPt/p5uWhc7ZNBshBz0ncu7WIpy/b
         LVflpnk8xCn5IpmZ/bOS7KgF3N7iGMTs/aeoaccnWatlRzJzhioghFJf8mmXh9gjX6Th
         zd0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615475; x=1798220275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=McrWFD1VyfzQB5tT3/t9E68fd70oDakI+jiP5P6UGbBG1MAhzmrKMTdxj6XrvR4XAN
         j66Dsx2RUv6Wt+Ta+pr1DbledIH/2n3duoXU+9IPxiKEefB+82t11mfnIqMExDn/sEY9
         3YWYviauhMDZYNJG4AxMICrvda7a151zJJud1Q33IVW6KmPMhdtwo8W1AFo1umytmGvW
         uO89UFfAbnsrWkLkfL9myl0hjAfJI8tk+NhNBidPH+6nAB7mmTk99hOzDRiHvS91f6Fn
         szLu9ZOl+K8mLvzJpfQqMKGySbUrYezo2Wi1tY1AggFiB9blUbC8c4CE88FtWX9cZPgw
         XYTA==
X-Forwarded-Encrypted: i=1; AL+hErEwBSPhYgF5rMdb8+w/OJSsfMv/C3r3YuA2CDQgi1OT/HdHi4zxFsXISeR2/L58NbRTO5JoN1r6Og==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlVQswaeGT0PDGupxHLPczrDUViSbzvO+SEYdZLV+iG6QZQGMf
	5HoDEn1WC9v8OeO7veT7fB4agHn+yeZggOKvGUqu3A4gSVW84/T+tBuO
X-Gm-Gg: AZFdTZdjj7XUsyNFTMn5u+WB1utmw78Kw16A493JPNhSB7Epm48X475IaruHK+gFKoa
	Vgs6A9KKuiocBjyaqELexZKnoK60Rr1g52qeQ68bM9knWG4p4HyZ0b3uMxZTcnMczZ22b60s6n/
	WgxbC9Rh4Qqasz1yJ8NxgH3xEs14jDGuVKXlbOnpxnh4OmVkWKFdEDReg80JVwza00KSrZXlJa6
	i3Yalbr3jnqO6vrBnTUBtpa3YEZkCubalM5J50yUqcULzpB0YNSOWV3W9Er77qS4Gd0xgtPQc7t
	9/xJJzHpBQK1m3mn0lmn735bVCH38wkHsmo3F0/pUHxkTCfFGAqL2QXHaXIEN8okuPJQ8yOYI70
	IGUnDeSnsqmVYxh0t9FmIqTn6i4Wlv2a0Mxbe8c2P1HTseoOuRzhlKomSiyjJsYrLWz5rvhoN7u
	Dk2vNVj+nO2WeuacY0zPVvUdv48miMAxyJtp7c4hAAkjm4A1VMNdkwLod4WjTyf9ODtNWs+cq8M
	YsUK4gQtvU18yVf9hhPsCOjXfmtpmZnb6CTuwUjIg4AgpBTzjdn/PB5cnkwYeid3KX17PCFGuHB
	bSddcIqj+rvzCclfVlKZ48RiLCP6lroq9wRb8cUQZprEzcpQQVlLeIJJIW0hA0TsCPY=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709;
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
