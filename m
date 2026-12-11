Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008519;
	b=QSdJNNtiYjHyw1nDicfrjDVIjjGdwqHZU4fKUikXi4pUNvew9bu2C4RThQb24M7bXzVB
	 3t+CzelOATeZWvBD0Bp9lMQPp0dDQBLAIew609jmRcwDrtEcHO6UrMe6kXNwhiy3v8Tlx
	 Dnl3Uhm2tBFUPVKXhkvUCd4orMHqawPosu/XoWJ/3A8EfHc4O0QLFcJcnSTiW+HebWBbJ
	 yaqYZRyqyyRb5nQ2wYj+QbABszWHUT4UsB2fmiVgSNE6F6wFs35IxfO4IkNFrCsRPyAcH
	 8wtsBivPpXbJpSPrxLGqLq2qsr9Fr5A1br1yqzpnXce9VrRdj3+uF/LAJJ+r2or7VYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka0E6R3ZJX3WrdUjMR5H1DQshoV+YFDxBHuyLS/NpCc=;
	b=zCVEwhFyh60A7dRjRBKx3JTFwVOI8w/dChSONC6PJNqyqLi6OPIb6rCHd4H3xqSgwjEh
	 JjidFtYek06XfjUVecXOygHoMjlOLd6oMOLlNWb8/Ie69LT2gdnfVUcYL6kYwQsSAz82c
	 irMrKPkpro9r2BE94W3GQV1kWKcPeBJWlNy9Bx46YDizlNa3mmWt0cid7v5YZtfMuvP/v
	 ZVGIs50sizeYHWEbmYUaQiXKpMHULcypo4FYvwWp6DBI+Drr0QTT9Nj4TtzucA/D+q0mV
	 GiwPwgKq1t6QfVbNw7iQdH+s2RWCtXnW0UL8hKjeYn902JaYeBGkJ6cIZ50OvOtvARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUYDH8j6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF7F606A31A;
	Fri, 11 Dec 2026 17:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUYDH8j6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E676D1F01562;
	Fri, 11 Dec 2026 17:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008518;
	bh=Ka0E6R3ZJX3WrdUjMR5H1DQshoV+YFDxBHuyLS/NpCc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hUYDH8j66csbAa8xifETxM6nEd43ESjtDC51KH7INRgc1yYW2ruzDs3H7IR+qLBOH
	 E0P1yOn8FvnarUlEFkzqZInb1TdLpjlEY9mUd290wBScefrlJMyMzXUbqSAGtCq1qs
	 LHWbbrtpx4f6Q77Co85bUyvhfIjvvuDXiScfKbS67aFHB3/fbI882AgYanpqxSQRJz
	 TGS2P5QuZtk5nBH79vzHu63m+tPekrJViz8i9ynTO/vch4XXwFLPX3QsQHioqnF4/H
	 PjRaKRr3nDDZFAtcLsAxg/oL+4fjypC/lj0wfEPJ/VNfOKYDQWeIw92++5qwAQ1Yr5
	 75usVRHErFqdw==
Date: Fri, 11 Dec 2026 17:01:52 +0000
From: Lee Jones <lee@kernel.org>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] thermal/drivers/qcom/tsens: Bound sensor
 initialisation by num_sensors
Message-ID: <20261211170152.GJ49569@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-6-lee@kernel.org>
 <axqA5yT2ik7M4qk-@mai.linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axqA5yT2ik7M4qk-@mai.linaro.org>

On Thu, 10 Dec 2026, Daniel Lezcano wrote:

> On Thu, Dec 03, 2026 at 07:54:16PM +0000, Lee Jones wrote:
> > tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
> > which may be smaller than the SoC default when #qcom,sensors is set in
> > Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
> > 8952, and 8956 index priv->sensor[] with hardcoded constants up to the
> > SoC maximum, writing past the end of the heap allocation when fewer
> > sensors are configured.
> > 
> > Replace the hardcoded assignments with static lookup tables and bound
> > each loop by priv->num_sensors.
> > 
> > Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come from DT")
> > Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  drivers/thermal/qcom/tsens-v0_1.c | 67 ++++++++++++-------------------
> >  drivers/thermal/qcom/tsens-v1.c   | 49 +++++++---------------
> >  2 files changed, 41 insertions(+), 75 deletions(-)
> > 
> > diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
> > index 32d2d3e33287..468da9e513e2 100644
> > --- a/drivers/thermal/qcom/tsens-v0_1.c
> > +++ b/drivers/thermal/qcom/tsens-v0_1.c
> > @@ -209,69 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
> >  
> >  static int __init init_8226(struct tsens_priv *priv)
> >  {
> > -	priv->sensor[0].slope = 2901;
> > -	priv->sensor[1].slope = 2846;
> > -	priv->sensor[2].slope = 3038;
> > -	priv->sensor[3].slope = 2955;
> > -	priv->sensor[4].slope = 2901;
> > -	priv->sensor[5].slope = 2846;
> > +	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };
> 
> Why static ?

To keep the lookup tables in .rodata rather than placing them on the
stack on each call.

That said, since all six init_*() helpers are marked __init, marking the
tables __initconst as well (so they are discarded after init) would be
better.  Happy to respin with __initconst, or drop static if you prefer.

-- 
Lee Jones
