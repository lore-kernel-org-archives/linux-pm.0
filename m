Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932896;
	b=nag1XVk96EA++y6bcAVJthOit+t6q6/JJDYdAkf14vDPBBuTMX2eslf88w4BpyGvqbmV
	 6lbaXJAWMovfv+vQpWJifiYIv2bSm2hJqDe0OxLpcwfRKe4W12FgTyyevAzhFJrGu5Geg
	 xUYHgDT73GDEOxsuJk7pwb5QV9NrXnVkrUBy5swFJ7T6TsfJdFkGsZr7yvgPv2u9QXNat
	 zw+RABP5shSskWsPxTi+jBpaHxE1pG48PzDEtO71z/jGtgzFWD+qO+3YJ3YCDD67za2FF
	 5Wjjo/vN3RATj0mv9TEMeXQCWHc25XNx+ybtr1Hdkc126muvc/MhIZ7jVy5RvTmxCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
	b=KBJL9i1tK4DLOOx9a6hxaYmr2xHXQfEKpQrs4zQPkpaR5XAdYfMX9ooqYWTIzLFAxELG
	 lh/yJbPerfw5zjtucUFts3IIU/5gbBApoNL2DI6Rtm5PflY5warsoS8zzZQYKr7UuTWs7
	 Wiz32r89111tmnmjPcewDYAxDze59ggFvewKPGphXRjhOeKPvNi6dZp42faq8ULQSMAHT
	 nrUNcI8TMLnmERla1h0BwiQaZAUxCgz+lvdfa9uPBmycD50Rq6qWN4xxAqguAvFyOUMw3
	 5NQvpKhgvmGjuDliGBjb3LnC0gZtLc2qFZOGzZ/JxIl1A48ByaO9FpLSpzx0zgXWYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cr6ZWOBH;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A26260A2608
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 20:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A26260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cr6ZWOBH
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1263742eec.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796932883; x=1797537683; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=cr6ZWOBHJrxkrT193UOxuwe2xZck3yYPF2yaRM4FNSiH+i9ZkNgAQnAIRlrTNZ81Gf
         Vdx0143zz6gBC4Tg5528kBe0cGn9qLmQn/PS6SaBy1FQVWoT3cqS/gytPWN6idP5cw+O
         6aOuZTqO+/lXl5E8YFXpt60LmUV0/juNDtl2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932883; x=1797537683;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=peumJDmiNqblHmQ5bBii0lPqAlw8kd9g5pcCwc0FjedQaEq8eBfpGCxQ6olK9Uc57r
         t0TPuR+ch+G2BvjcprYyQwqaRNO5cM9fA9nHxvX9Tbo4FBulZHnI8UjtW95l2Q0EANOs
         15o69faoRMbCyEZijNWmDWDE7Ek9ve/TTZSBGUS9aargWypI0gyEjxMm3mq6wBRB7e0I
         HIq1iA7B2GrjKDllvE7J7rlpygMTuCvYZ2tF0BJvWhnkcHMe4iONZEFILHAQUNQodUHg
         5q5CAyiUb2q7LnxBtrb0kjrX5SxePUSzgAus7x3/5pl22QqFvUo5S/K6nnj9eIPgSVyI
         e3ZA==
X-Forwarded-Encrypted: i=1; AL+hErFKvdKHpjNguRXA+yXOYkvve9j3tQbxMOMcQqldFf46VyoOtFDcFr1SRWZef9qEdbjYLQWmza4NbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEj6OU7T9Ts+WqEnXnkWEIRY7uHfNMFchePggP8WkyVHboAWL++
	vWGHse+KVjeo3OhNfdj+slsjSkyazBaKmmeuuovrWK37LRIUBepAJLz5uWn7olcvxA==
X-Gm-Gg: AZFdTZfYaoRNTHPTUPZOWPJE3uIRny5zvKe53t/sgAaTR0RMAko9oP6metWLIsT1TKG
	BxzbCSBQfn5of2u2f0V65V4XkD0Y5a0v4cJbXnm77lfewhxVXCGWQQCtSCXyp83QgQswyga3en3
	8trnPZMbrgHKcFEjtk9St0vRiN2XpIR4X78ULS9qFdS8T7Iep4Kvx58wABtCWUVLHvLyz6Qf7C5
	O5hdbGk3o8JdcscIDIVKd72tcidvGMuq2c+09pNIRecRMwFAVX+lnpIs3mn1VEew17z4kAhiw1D
	Mogg8BzhxVwFBJ6KXLhpMAe9QvW98tGMAZNtLD3wY+5JQgKyv3Fkr4S/7JrwC3u5P2fnFTWb5CF
	8N3mQP3EINXo55pBuM6ANAXmfFLHxnrR1ntaICTKvic3W7M0m9AdGPyWISlTkn+f6FZxtqGYrvd
	tXeuLDsK9WVq1yxQnCgGUj/8PKt2r9ybZIg+nF4yo1ettusxorJXbo9bzg/cq9Vz68AltTYNJzt
	YLrgG69dpUWlE/QoeICb49wmlRRWdTHce/DeA1hdkSybidCaNnFAgjZkZ72Oq8kFrdaRI8MWmpM
	tmyeJTxYWggimaUHvDunB63soUIvCFw+oqOEC0plrx7ptLzx8k8Q+qgK70FXPdOmcQQ=
X-Received: by 2002:a05:7300:e9d7:20b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389e39d6331mr104863eec.6.1796932883087;
        Thu, 10 Dec 2026 12:01:23 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d84b:4b09:234b:50f])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-389e3589289sm379396eec.18.2026.12.10.12.01.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:22 -0800 (PST)
Date: Thu, 10 Dec 2026 12:01:20 -0800
From: Brian Norris <briannorris@chromium.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Jakub =?utf-8?B?R8WCb3dhY2tp?= <jglow@google.com>,
	linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
	Mariano Marciello <mmarciello@google.com>,
	google-soc@lists.linux.dev
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
Message-ID: <axsFEJe0WMpfkRtH@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>

Hi Ulf,

On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> >
> > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > the power domains on these SoCs. We talk to the CPM over a pair of
> > mailboxes, and we hide many of these details beneath a
> > cpm_send_message() API.
> >
> > Tensor SoCs consist of various regions called Subsystem Wrappers
> > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > interfacing with the Local Power and Clock Manager (LPCM) associated
> > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > complicated enough we simply expose a single "power domain ID" in the
> > device tree binding, and figure out the rest of the details by per-SoC
> > tables.
> >
> > Most of the complexity in this driver is in the hardware tables, and the
> > mappings between domains.
> >
> > Because it may be useful both for reviewers familiar with the downstream
> > Linux support for these devices, or for future developers looking at
> > adapting/improving/adding further features later on, it's worth noting
> > some major deviations from the downstream drivers:
> >
> >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> >    upstream Linux, so rather than a bunch of DT nodes and platform
> >    devices, most/all CPM services are simply instantiated as auxiliary
> >    devices from the CPM driver, and share the same CPM DT node.
> >
> >  * As a corollary to the DT restructuring: we eliminate the use of
> >    per-domain DT nodes. Downstream DTs would describe each power domain
> >    as its own node (with #power-domain-cells = <0>), and a variety of
> >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> >    in the driver's per-SoC tables instead, and devices simply use a
> >    single cell (power domain ID) to refer to which domain they use.
> >
> >  * Use devm more heavily
> >
> >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> >    excessive power-on latency during system resume. It required unsound
> >    overrides to basic genpd functionality. I assume it should be
> >    replaced by more aggressive use of direct-complete eventually.
> >
> >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> >    downstream.
> >
> >  * Drop debugfs test helpers
> >
> >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> >    on the SoC, but it also can be powered off temporarily for reset or
> >    similar. Any drivers for this component should simply manage its
> >    wakeup status properly, to ensure it stays "on" in the appropriate
> >    system suspend states.
> >
> > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > ---
> >
> > Changes in v2:
> >  * Move pmdomain per-SoC info from .h to .c file
> >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> >  * Restructure pmdomain SoC tables for simplicity and readability
> >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> >    ...)


> > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > new file mode 100644
> 
> [...]
> 
> > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > +       [PD_SSWRP_AOC] = {
> > +               .name = "sswrp-aoc-pd",
> > +               .type = CPM_PD_LPB,
> > +               .lpb_id = LPB_ID_AOC,
> > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > +               .on_at_init = true,
> > +       },
> > +       [PD_AOC_CORE] = {
> > +               .name = "aoc-core-pd",
> > +               .type = CPM_PD_LPCM,
> > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > +               .subdomain_id = SUB_AOC_CORE,
> > +               .on_at_init = true,
> > +               .parent_id = PD_SSWRP_AOC,
> 
> I think it's better to model the PM domain hierarchy properly with
> separate PM domains/genpds.

To be clear, I think I'm already doing this? See how cpm-power.c
registers all domains (pm_genpd_init()) and then for those with
.parent_id, locates the proper parent and calls
pm_genpd_add_subdomain().

> Moreover, we have generic power domain DT
> bindings to use to describe parent/childs domains, I think it would be
> better to use them rather than hard coding them here.

May I ask: why? It feels like this complicates things (see below), and
I'm not sure where it really reduces hard coding or makes things more
flexible -- we need fairly large tables of fixed per-SoC details in
either case, but now we need to split them across DT and driver, and
avoid any mismatches.

Is the main advantage in utilizing shared registration code (at the
expense of a more complex DT binding)?

> Please see the power-domains-child-ids DT property along with the
> genpd of helper function of_genpd_add_child_ids().

I'm not sure if I understand your full suggestion, so I'd like to map
out what I'm interpreting, and see whether the implications make sense.

For the DT: it currently looks like:

	cpm: power-controller {
		compatible = "google,lga-cpm";
		#power-domain-cells = <1>;
		#clock-cells = <1>;
		...
		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
			regulators { ... };
			...
		};
	};

I think you're essentially requesting:

	cpm: system-controller {
		compatible = "google,lga-cpm";
		#clock-cells = <1>;
		...
		cpm_pd: power-controller {
			// does this need its own 'compatible' ?

			#power-domain-cells = <1>;
			power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
			power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
		};

		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
		};
	};

Notably, this requires a new node because I do not want 'cpm' to have
its own 'power-domains' property -- doing so would create ambiguity for
the other functions within this multi-device (i.e., it would appear to
be describing domains that should also attach to the clock controller,
reset controller, irqchip, ...).

Is this structure what you're looking for?

If so:

This adds a little complication to clock handling. CPM clocks have a
dependency on power domains. This is easily expressed today, where
clocks come from the same 'cpm' node and can simply look up their known
firmware-ID -> PD-ID mapping directly on the same node. Now, they need
to find the 'cpm_pd' subnode for this. Doable, but would require
teaching multiple drivers to memorize the 'power-controller' subnode
name or some similar scheme. Is this what you'd like to see?

(Or alternatives that seem worse: expose each clock as its own node,
solely to attach 'power-domains' properties to them.)

For of_genpd_add_child_ids(): because these will be self-referential /
intra-provider children, it requires that we expose PDs
(of_genpd_add_provider_onecell()) before linking the parents properly
(of_genpd_add_child_ids()). That seems dangerous, and a regression from
the current driver proposal. (We could possibly special-case
'parent_args.np == np', but this gets messy if you start assuming
genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
this.)

Let me know your thoughts, and I can try to prep v3.

Regards,
Brian
