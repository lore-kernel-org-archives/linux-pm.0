Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260379;
	b=g84WkLR/tu1VNXs1yFKBmVULYk+F0NNTIdbXKKxBQb8ddskRT+1vxosjSBYBHHZf8rtJ
	 n1XOQVaVUN8wm+K8FprB/gVKUBMHe3hKwEYxgnaCxMzYOlmRWj4lQW1QzKd9bMhc4NlS9
	 w9JL73VG4m8XaFzHzyOio/V/iFuc6A4O+X34JvxU2sgH2+HlYfoMKAiHzvBY6mGApSIwZ
	 n7CdOvcaeV3FgL6NZjZcRQk+EWxQ1ipX51OBX9vG4lIRyvenf5TxQL0N5bDVB/ZX+Y9L8
	 Q+zopL6bPv2+nTD/kEBLHjyWwxT1vmweiYsf+EHQnk6/L+3xD0wZlNllGTLJ3pkLw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260379;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
	b=uDvQWYTFKiEr7B4NR8VJPLnxZCIaBzN8l48if65qhx/x/dzPqwegECyQ1tll2YX9Oa0z
	 ZZJQEFu+Xp2+dpBsqsbv1sDmK0LuS9I5VkWoQhf39vNw44WPHhiQP0UvFQJOp4ET6cN9Z
	 pg9Ekye8nngemOz0URWPhalhXM4OQUuWbQN5MHyw/nuJGgQc8klR2feyBPTlVkb7rk+jc
	 DCwr+IlXdP8yIoEtdmA1CcNWYVaNgV0eHAW/yG1xYyaU9Wolb8hHR9xrxlyuW2GBMWebN
	 w0CMmCqdSCJkCR/o+Jl3jLjGo8GMlHXgGzCTyRqel2J4vNg4tBtyGxCaAnWAvAPI99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83F3606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so1153949e0c.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:59:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260378; x=1797865178;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
        b=aLcrrb5x/T/GaENcH/vZTRRj/PZOsSG57gb7NTkDZ89EZBnx3WPuJbd8x/Gyioc8pK
         xydSHKR2FfJUqYqzp2lmAmvptv5V7BzhZPpc/LdDMOWWT0R+ULoDJMUQDLvMBMr9yZgD
         0XKw67USmTpIedOqKE8yzRBgB4sGoWVFtELmaZXi0cJbu29CUhtCmMTiewuJ/a3A8su0
         T53TYbS2dbY3gSgP33opohKQCXzxzbJS2Mq1rtCyVjTfbJ2kcWx6jn8IsW7cHlVXnkOg
         mLScQbap7Pi+CZXkewHiZTGuVs3uBksDSxSoR0k920F4WzJ9wsWCDkhLCyl1PmIsVT09
         zNkQ==
X-Forwarded-Encrypted: i=1; AL+hErF6bHYYSrlIWCkxFGsUVcvbp1zTHBq+K1MeCKDQChwscl/iLc/rpDoqHlbyjZpBN5ulambfpl4y5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Rwh6/RFRQ1A0TotkFj9FbVd/Qu9FDsOOLy3mOepQcCOn4l7H
	gSz1rHXQnDeir+gum+Y//203WBLY8Xcy3/TQeR6z1w3qSXC4DkRzwr3xWsFEjC11
X-Gm-Gg: AZFdTZfqX4OzNCv7ZmIDLOj4Rq80pJw6d2kkHqXfUzUsV6hcxuttyaoq8/fqDuzPUe/
	LdQuliVsdcJa7i9ys6BWCImKcm5C2I6gUiFzn8z3lM5NE7bAtsm92F1PkuaGeS4g8p/vEqEM48a
	4kFBfSGe/KU04HnXpDNMuAXstIf6FSBv6bjo4OWLitGM1ww/ZO/WnCAku+Q2kRqYp7XJC0tr0xf
	XAvks7UBf+C/KpqN1/J/0QphVJLQK64+isrEbDRT+IiSHPQQWzjI8sn5CWtKL3S6gE1wpP/zXOV
	3sGS0hUznKS5LSnjV+6stCOhFsOK7UtFo9UQQY4+9ZbGGxbxEmu9PzSzg0t4ywASkfzFzjfJj6C
	R7WOqNJqCt/nuXGj9WNYa1UGKpUGbR0i4PB7LaeGKv8bxDNueA0c1OMjmqtVQ5nX80uVzMJkrU3
	ztJEcn6WYGx4Dhv4lgvVl4VVpqsN/Di30cHwmmb7L1fjrLoczCJ4zrJ24eAb7L049TZBO8H59fB
	q3+1hmiGWgJfVw8YTyVPb/u3aVLHZLC0au/IMy67YrJAtwj0kud+zbJsDVTbHkT/g4RVm6NC2R9
	dFb4PERo9x8eJDIVk5BOSVZIZN+lRktwHY2Wqby9R2LQX+bI/0z9vWIs4Db0NCyHJC4idxz/Eh2
	2Cso2Ub3LzabT
X-Received: by 2002:a05:6123:2c5:b0:5f0:4195:1677 with SMTP id 71dfb90a1353d-5f180228e7emr3019579e0c.16.1797260377601;
        Mon, 14 Dec 2026 06:59:37 -0800 (PST)
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com. [209.85.217.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df55010sm1978327e0c.12.2026.12.14.06.59.35
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:59:36 -0800 (PST)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc91ddf447so925860137.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:59:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJcIrCsKiqvgtxb3KqUL4k47vVNLovewzE1+45Ae/Cf4CNavMFLZ4iyNPPp4XyH2YWE328jVRuqQ==@vger.kernel.org
X-Received: by 2002:a05:6102:161f:b0:7db:13da:e31c with SMTP id
 ada2fe7eead31-7db8e184f4emr2582471137.35.1797260375599; Mon, 14 Dec 2026
 06:59:35 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org>
In-Reply-To: <20260508123910.114273-1-ulf.hansson@linaro.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 14 Dec 2026 15:59:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
X-Gm-Features: Aa3M54qcHqbyMgKnC6PlCIu3GY1K6Es7q_VM3RKNx88Jyh-jpf4nzcK0BdZs5Fo
Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Ulf Hansson <ulf.hansson@linaro.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Peng Fan <peng.fan@oss.nxp.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ulf,

On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> Changes in v3:
>         - Dropped tested-by tags from Geert, due to changes in patch2.

FTR, I had this series in my local tree for the last half year, so
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Unforunuately I have to drop it, as it conflicts with
"[PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup"
https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.com

>         - Addressed the comments from Danilo and Geert, more information in the
>         changelog for each patch.
>
> Assuming this is accepted, the best merge strategy would be for Danilo to pick
> up the driver core patches (1 to 4) and host a branch that I can pull into my
> pmdomain tree so I can take the rest of the series. Danilo, please let me know
> what you prefer.
>
> Since the introduction [1] of the common sync_state support for pmdomains
> (genpd), we have encountered a lot of various interesting problems. In most
> cases the new behaviour of genpd triggered some weird platform specific bugs.
>
> That said, in LPC in Tokyo me and Saravana hosted a session to walk through the
> remaining limitations that we have found for genpd's sync state support. In
> particular, we discussed the problems we have for the so-called onecell power
> domain providers, where a single provider typically provides multiple
> independent power domains, all with their own set of consumers.
>
> Note that, onecell power domain providers are very common. It's being used by
> many SoCs/platforms/technologies. To name a few:
> SCMI, Qualcomm, NXP, Mediatek, Renesas, TI, etc.
>
> Anyway, in these cases, the generic sync_state mechanism with fw_devlink isn't
> fine grained enough, as we end up waiting for all consumers for all power
> domains before the ->sync_callback gets called for the supplier/provider. In
> other words, we may end up keeping unused power domains powered-on, for no good
> reasons.
>
> The series intends to fix this problem. Please have a look at the commit
> messages for more details and help review/test!
>
> Kind regards
> Ulf Hansson
>
> [1]
> https://lore.kernel.org/all/20250701114733.636510-1-ulf.hansson@linaro.org/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
