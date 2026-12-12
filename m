Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034735;
	b=K/VE71tsfqDVceLB5iw5h6iTMKUrKJRxfKppsUOmZZMTo2KITruRslFsxS2avtjrXiv8
	 sZDW4emKqN/aPg1NrGRQTllHvk24Hw78/PSlcKtIk+0kkv3InXNEL9Wnl6hJ5FM0EvOjo
	 Qlx0trw97Aqc6506O0qE3ArSB82OhOt+JhIGPNd6YuoXhJP0OA4BntU+N+dxAqwmRnOBZ
	 656CnPG+7w6bWVTZfYQHO0ATVQRQUDQ989wcwwB1xwYQNoh/sq1v5EY6XWqT2e/z5z1cG
	 ZlcV3MBCDb7KLGYwjQ1WB78YVowm1DHI4Kcb+991klTGaAtr/Uw/8BuJefOThjiXXDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
	b=N/y2kyhxmqea2ChCxQI6O9VvlJGFBik40hNDDO3O1NT7dEPzfJ6AXkCMGXSnIub1/oA+
	 /gvaUORV5XZuQYsc1uDiTFGF95R4K3808PAaRa0CsP6EYcXp3Rc0cv15vpFg29NW+V4uH
	 myr6K1OKaYYumDQBeMFI4F0Dai2ZfozWbvpQQtXrTgcQn0cbEZLVY3X6si8i7FearEd4Q
	 FClIsRT6QHpU1H6Cljna3x7fwRRrtcPf8wyCx0hwd0b4StUcBwLRkDvMmA1k/fVA0eRFc
	 1eLd0/FufP1p+P6xRcHYN8p6IMGEYN2wBTfTCH/Hc733ngXTn0M9ZQyYs0HL2TGqdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QzMwY82Z;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E2E606A325
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E2E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QzMwY82Z
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3029459c88.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797034734; x=1797639534; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=QzMwY82Z2i1mf5QFZAwYHTrAhIVrgh1iskwpuynXBgHxKwjeejwUpzcDGjex0oijyD
         CSw9VClZEoM4IqIoaJsR2v81z4H03yBOl8e1tWS9QytKWkX16TQWN1io6sFdyYks3rUM
         wXZBbCbAuI4AitpM3WdYR7lw9qBDpFwUUVD5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034734; x=1797639534;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=XR6NT6rIwORG3HGZPpj4g2OTCn3p9D87ucIpzGO/AMdZTmBELovVtehs9v1DqORYKG
         lCnmDczHqZ0JSfqDC2Umjma4dAftUgGgh/N57YOVYu7E+Eew899IRaV/1bHeA8/z6D4r
         /qhNPqi0fA3A4QV1S2BZdStNvbunmUkRvUBrQvNwzu00mKBH02gZD88LMr+NEy5TrDdx
         yZFIW55HPdIvdwiRMpsIpABFXn3Qhh5OwCkAA3PWoYGZnQ7zkmufMwvMtIHoeTd5cqGO
         kFcRqXwpzXk4kVepsr8eyuJzL2eJxf7LjWT3ZoaWlvruhJlqZ9mJCXCrBr1ybi/a/j7/
         OzDw==
X-Forwarded-Encrypted: i=1; AL+hErEqGGWlRULXXzb3rMLPyK0O3rAAIjIY9tYYlEIljkgAdsRSFA9wZGOHtVxsGDnHQjLKTJK89T/dkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HSnpEBCPqXQqTuA42IZORdo1ivsl/MUnD2bypz4hVuFfdXCT/
	+8uaEjfTGr79RXXjy0NInCmuIWK3PQEMLoVGLXgdwhe2vedde+o2U1/RQX0SFe58qw==
X-Gm-Gg: AZFdTZePFFP0e5bf14iw0w8Mmg9m7rVgdDGh32K3s7ua5hr4AqFp90/W4P5eegZu3Yj
	srU/tQ9rOUgd0xAMV7OD2Kxr66XjqawpgLw1hpsy/XgWSsGFodghfC2+xRzYI/tMQwhKYy5mgEg
	WNRtIc2Cun/aypxpI8IEufENzC5DizA0eNEgxAgu2ac6+Nn2nexeLdLqhghc1GqgiMeNFCHuWIp
	qZLRacMMMrbhSS+CPIyo6jPkMdR24vtrO2y+Jsdepcmy0wQxaCGrt/JZaEjN7TWM2+QMtrwV9Ci
	ED8bjaf1u9OB5bgrROohD3hwMeKpWUfvUytxBwdlgpuhI3+P9QFJ4st86ICBp/Vt5uElqwadfpU
	eGKR9JZkTYiSDDyFpcEOQiV+OD4FT1da+OU/oEkMnkPqOidUAGNrjEN0J7VI2OKtsH2VIW2cLrC
	T6VFfNZO5Hkuc3nzzAbY1b9lIDH5pAglZRLVCuS4zYjnXEkVbNCeyomtAFmjNyIDyp8FfKai7tW
	B9AsIJ1FIbk/ACM2UtFWfgr4JVHpDMSNn9NwJy2Y0Tyhk6y9fCgTIUv2ptYf1M2nqk/Cwrln7MH
	HhiGjvmf/rS96ZEC7HHqUua7RIq2VcdfF8FeRfK/qQHkDEYljgW465r7ylKm0Dx2dS2bF5tRzAB
	jWUBG1uWE05yeSw==
X-Received: by 2002:a05:701b:2406:b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b621bd190emr256146c88.26.1797034734065;
        Fri, 11 Dec 2026 16:18:54 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:216c:74e7:c388:89e3])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b622068077sm707194c88.2.2026.12.11.16.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:18:53 -0800 (PST)
Date: Fri, 11 Dec 2026 16:18:51 -0800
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
Message-ID: <axyS6z5thLT99u0h@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com>
 <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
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
In-Reply-To: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>

Hi Ulf,

On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> On Thu, Dec 10, 2026 at 9:01 PM Brian Norris <briannorris@chromium.org> wrote:
> >
> > Hi Ulf,
> >
> > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> > > >
> > > > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > > > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > > mailboxes, and we hide many of these details beneath a
> > > > cpm_send_message() API.
> > > >
> > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > > complicated enough we simply expose a single "power domain ID" in the
> > > > device tree binding, and figure out the rest of the details by per-SoC
> > > > tables.
> > > >
> > > > Most of the complexity in this driver is in the hardware tables, and the
> > > > mappings between domains.
> > > >
> > > > Because it may be useful both for reviewers familiar with the downstream
> > > > Linux support for these devices, or for future developers looking at
> > > > adapting/improving/adding further features later on, it's worth noting
> > > > some major deviations from the downstream drivers:
> > > >
> > > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> > > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > > >    devices, most/all CPM services are simply instantiated as auxiliary
> > > >    devices from the CPM driver, and share the same CPM DT node.
> > > >
> > > >  * As a corollary to the DT restructuring: we eliminate the use of
> > > >    per-domain DT nodes. Downstream DTs would describe each power domain
> > > >    as its own node (with #power-domain-cells = <0>), and a variety of
> > > >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> > > >    in the driver's per-SoC tables instead, and devices simply use a
> > > >    single cell (power domain ID) to refer to which domain they use.
> > > >
> > > >  * Use devm more heavily
> > > >
> > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> > > >    excessive power-on latency during system resume. It required unsound
> > > >    overrides to basic genpd functionality. I assume it should be
> > > >    replaced by more aggressive use of direct-complete eventually.
> > > >
> > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > > >    downstream.
> > > >
> > > >  * Drop debugfs test helpers
> > > >
> > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> > > >    on the SoC, but it also can be powered off temporarily for reset or
> > > >    similar. Any drivers for this component should simply manage its
> > > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > > >    system suspend states.
> > > >
> > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > ---
> > > >
> > > > Changes in v2:
> > > >  * Move pmdomain per-SoC info from .h to .c file
> > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > > >    ...)
> >
> >
> > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > > > new file mode 100644
> > >
> > > [...]
> > >
> > > > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > > > +       [PD_SSWRP_AOC] = {
> > > > +               .name = "sswrp-aoc-pd",
> > > > +               .type = CPM_PD_LPB,
> > > > +               .lpb_id = LPB_ID_AOC,
> > > > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > > > +               .on_at_init = true,
> > > > +       },
> > > > +       [PD_AOC_CORE] = {
> > > > +               .name = "aoc-core-pd",
> > > > +               .type = CPM_PD_LPCM,
> > > > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > > > +               .subdomain_id = SUB_AOC_CORE,
> > > > +               .on_at_init = true,
> > > > +               .parent_id = PD_SSWRP_AOC,
> > >
> > > I think it's better to model the PM domain hierarchy properly with
> > > separate PM domains/genpds.
> >
> > To be clear, I think I'm already doing this? See how cpm-power.c
> > registers all domains (pm_genpd_init()) and then for those with
> > .parent_id, locates the proper parent and calls
> > pm_genpd_add_subdomain().
> >
> > > Moreover, we have generic power domain DT
> > > bindings to use to describe parent/childs domains, I think it would be
> > > better to use them rather than hard coding them here.
> >
> > May I ask: why? It feels like this complicates things (see below), and
> > I'm not sure where it really reduces hard coding or makes things more
> > flexible -- we need fairly large tables of fixed per-SoC details in
> > either case, but now we need to split them across DT and driver, and
> > avoid any mismatches.
> >
> > Is the main advantage in utilizing shared registration code (at the
> > expense of a more complex DT binding)?
> 
> By describing them in DT, we can allow fw_devlink to see them and all
> that comes with it.

What are those benefits? Notably, I think you're not actually suggesting
a new 'struct device' in here, and fw_devlink only operates at that
level. So I don't think there are any new devlinks here that didn't
already exist.

> > > Please see the power-domains-child-ids DT property along with the
> > > genpd of helper function of_genpd_add_child_ids().
> >
> > I'm not sure if I understand your full suggestion, so I'd like to map
> > out what I'm interpreting, and see whether the implications make sense.
> >
> > For the DT: it currently looks like:
> >
> >         cpm: power-controller {
> >                 compatible = "google,lga-cpm";
> >                 #power-domain-cells = <1>;
> >                 #clock-cells = <1>;
> >                 ...
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                         regulators { ... };
> >                         ...
> >                 };
> >         };
> >
> > I think you're essentially requesting:
> >
> >         cpm: system-controller {
> >                 compatible = "google,lga-cpm";
> >                 #clock-cells = <1>;
> >                 ...
> >                 cpm_pd: power-controller {
> >                         // does this need its own 'compatible' ?
> >
> >                         #power-domain-cells = <1>;
> >                         power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
> >                         power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> >                 };
> 
> No, this looks awkward. The node has a cyclic dependency to itself.

Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
ux500: Add power domains"), in linux-next) also has cyclic
dependencies...

> Instead, the "cpm: system-controller" is probably the correct place to
> specify the parent domain with a #power-domain-cells = <1>.
> 
> Then for the child power domains, a child node in DT should be used.
> Along the lines of:
> 
> cpm_pd_child: power-controller {
>       #power-domain-cells = <1>;
>       power-domains = <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
>       power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> };

Hmm, I'm still not sure how that one will turn out. The hierarchy here
is up to 4 levels deep, so that's a lot of new artificial
power-controller nodes. And it means my genpd driver now has to
dynamically walk its descendants to create a bunch of providers.

And it again makes it even harder for the clock driver to find the
correct power controller node. (Or, perhaps I'm doing it all wrong in
patch 4?)

All in all, it feels like power-domains-child-ids is most relevant for a
cross-provider hierarchy, and not necessarily for an intra-provider
hierarchy.

> >
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                 };
> >         };
> >
> > Notably, this requires a new node because I do not want 'cpm' to have
> > its own 'power-domains' property -- doing so would create ambiguity for
> > the other functions within this multi-device (i.e., it would appear to
> > be describing domains that should also attach to the clock controller,
> > reset controller, irqchip, ...).
> 
> Not sure what the problem is with that. We have plenty of cases where
> a device node represents a provider of multiple types (clks,
> power-domain, reset, etc).

I was specifically talking about the 'power-domains' property, as placed
on the same node as the clock controller.

In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
(try to) attach those domains to all of the above devices, which is
semantically wrong (even though it will fail, as there is likely more
than 1 domain entry).

But I see you were suggesting inventing new DT nodes for these
sub-power-controllers. So that concern is not relevant.

> In many of those case, it also make sense to spin of an auxiliary
> device/driver per provider type from the parent platform driver.
> Except that it makes sense from high level point of view, it also
> allows us to put the clock driver in the clock subsystem and the
> power-domain driver in pmdomain subsystem, for example. You should
> probably do that here as well, if it makes sense of course.

To be clear, this series already uses auxiliary devices for its genpd
provider, clock, irqchip, and reset drivers.

> > Is this structure what you're looking for?
> >
> > If so:
> >
> > This adds a little complication to clock handling. CPM clocks have a
> > dependency on power domains. This is easily expressed today, where
> > clocks come from the same 'cpm' node and can simply look up their known
> > firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> > to find the 'cpm_pd' subnode for this. Doable, but would require
> > teaching multiple drivers to memorize the 'power-controller' subnode
> > name or some similar scheme. Is this what you'd like to see?

I don't think you addressed this point. Specifically, see
cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
your suggested DT structure.

Brian

> > (Or alternatives that seem worse: expose each clock as its own node,
> > solely to attach 'power-domains' properties to them.)
> >
> > For of_genpd_add_child_ids(): because these will be self-referential /
> > intra-provider children, it requires that we expose PDs
> > (of_genpd_add_provider_onecell()) before linking the parents properly
> > (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> > the current driver proposal. (We could possibly special-case
> > 'parent_args.np == np', but this gets messy if you start assuming
> > genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> > this.)
> >
> > Let me know your thoughts, and I can try to prep v3.
> 
> See above.
> 
> Kind regards
> Uffe
