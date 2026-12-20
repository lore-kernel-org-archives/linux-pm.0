Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774440;
	b=5rfFLCi/YGudZps4BuYINbs1DZqZXSfIH23JwS21ouASLgPPjJzhq07ew10dqdjtcW4B
	 Hi7eKgBsm45j3bnkF9hT5GxhrbfLw33krkR1ik+dl+hn/cvx8EwSVsX+wdB8TvCy9WBg1
	 YxkhJV61rALS6Av6vFQRxKVdmfHcRIsuITLUnbaHJ/xtKVDnEj0lLrQ1S/zltIsnvOAqT
	 aQWgAFXgHTpmqPA4V2/EwooGVYxHvIWk1wULYMScP6MEe4tAS+x21E4sZ3SlJzWg2LZPF
	 Sl93Y8CEU4ojVF9QjTvCt3tUHPUY4NR/PdaH4RnXzH9Mn3PzsFuQcA+9Fdx5S9k6y8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774440;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=aqejea88UipaFQfrR+8evdplkQdDGDuEw4EiraithSw=;
	b=qUZk0yMlqZCkSXJkInSlwLoHI4stYWKEA3wyQ4dlma42m0NWufn3eJPWIsE7vnYJSpym
	 +oRz+CsGQ4rS2+XhzLGaryuENZjf9lpQ3tNJ4nqF9ekrvORxpl6/vAeg4vdk74oVwncYp
	 3GvsJZdfu8yUBFHgJpJuIOQssXDlfl1QE9vE/1fHv1f7s9MNYuLnjDjwy9KxQK5Ud/A0a
	 VIAK4tEYiNgoFrUajfGFhZ28LAR+9RevMvU7SPL/5Xf1g+pyJr0YkgHEATyoVFokUc/c1
	 Yb858KP+E0hfvJeEowp04aXMTua7it0ID1yOo3vNLiFZf1jC0fywP+ntHoUooxREUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kspSyV8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CB4606A31A;
	Sun, 20 Dec 2026 13:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kspSyV8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C7A1F000D9;
	Sun, 20 Dec 2026 13:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774439;
	bh=aqejea88UipaFQfrR+8evdplkQdDGDuEw4EiraithSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kspSyV8JW623sSM3jz8XIG4zxbwAV7E9C03N2CLvjAr3IRNQ4Vz44OqXh7+vnJcer
	 fF/xjg6fnnt4IScJE86AtGnPTwh3ip4ykxUCsr/AT0KV53Q5grorpoKf4DIaS3X9XX
	 xZTLjRcEd1rx5D31HNbyc4HPspi7VEL/4mFGIYmb37pZdokIqMPtSBAMQp1FOimG6/
	 rLa7SHGT0W/+d0W4gnyJXA4VoEyN1ec43+r3Uvg6xxCSTMdFTputwKBe9kHIhdWTSl
	 StddMiOrZJG9F/g0pLmNPq1vH9vgKW69VWxbZm0mCAQIIFk4rhqfXL4tIPvDlsQCIo
	 vlUrPAWW3kzig==
Received: by pali.im (Postfix)
	id 73CF34C3; Sun, 20 Dec 2026 14:47:16 +0100 (CET)
Date: Sun, 20 Dec 2026 14:47:16 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>,
	linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
	Marco Mattiolo <marco.mattiolo@hotmail.it>
Subject: Re: [PATCH] power: supply: bq27xxx: Warn on unrecognized replacement
 batteries
Message-ID: <20261220134716.yw5ntyk57sk5ukgz@pali>
References: <20261220-op6-bq27541-repl-v1-1-cc5c59e305ce@ixit.cz>
 <20261220131218.yb6tdhpp2btv6bv3@pali>
 <9bb945cd-4b10-4780-a555-c013030d0d7b@ixit.cz>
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
In-Reply-To: <9bb945cd-4b10-4780-a555-c013030d0d7b@ixit.cz>
User-Agent: NeoMutt/20180716

On Sunday 20 December 2026 14:34:08 David Heidelberg wrote:
> On 20/12/2026 14:12, Pali Rohár wrote:
> 
> [...]
> 
> > >   #define BQ27411_DEVICE_TYPE		0x0421
> > >   #define BQ27541_DEVICE_TYPE		0x0541
> > > +#define BQ27541_COMPAT_DEVICE_TYPE	0x7411
> > 
> > This part of code starts to be unreadable. So...
> > 
> > - We should keep commands sorted by value.
> 
> It's sorted by value (don't miss the 0 vs 7 at the beginning).

I wrote about "commands" which you removed from the quoted email.
Values for this device type command are sorted.

> > 
> > - Above 3 constants are enums returned by BQ27XXX_DEVICE_TYPE command.
> >    Enums (either real C enum, or list of defines) should have common
> >    prefix, not suffix.
> 
> Make sense, I'll add this one with prefix, but the overall fix will have to
> go to 7.6 I guess.

Sure.

> > 
> > I think that I wrote these comments before, but AI was not able to address it.
> > 
> > About name "BQ27541_COMPAT_DEVICE_TYPE", this looks to be too generic.
> > What kind of compat? It has its own unique identification number 0x7411,
> > so I guess that this battery has some name and manufactor (even it is
> > not TI or some TI-supplied one). It would make sense to put the real /
> > correct name and not hiding it.
> 
> No way to find out (search, DeepSeek LLM search). Information not available
> on the internet. Nothing above the GitLab issue without additional info.
> 
> I was thinking about UNK7411 -> DEVICE_TYPE_BQ27541_UNK7411

Do you have a user report about this battery, right? Could you ask user
how is the battery labeled? Or what it has on it? Maybe there can be
some useful info. It is not unknown.

> > 
> > >   #define BQ27XXX_RS			(20) /* Resistor sense mOhm */
> > >   #define BQ27XXX_POWER_CONSTANT		(29200) /* 29.2 µV^2 * 1000 */
> > >   #define BQ27XXX_CURRENT_CONSTANT	(3570) /* 3.57 µV * 1000 */
> > >   #define INVALID_REG_ADDR	0xff
> > >   /*
> > > @@ -1200,16 +1201,21 @@ static int bq27xxx_battery_check_device_type(struct bq27xxx_device_info *di)
> > >   	switch (ret) {
> > >   	case BQ27411_DEVICE_TYPE:
> > >   		detected_chip = BQ27411;
> > >   		break;
> > >   	case BQ27541_DEVICE_TYPE:
> > >   		detected_chip = BQ27541;
> > >   		break;
> > > +	case BQ27541_COMPAT_DEVICE_TYPE:
> > > +		detected_chip = BQ27541;
> > > +		dev_warn(di->dev,
> > > +			 "Non-genuine fuel gauge detected!\n");
> > > +		break;
> > 
> > And this is the problem which I though that will happen...
> > 
> > We are dealing here with two issues and fixing one will break second one.
> > 
> > There is a need to support bq kernel driver to load also with wrong type
> > in device tree. And another need from bq kernel driver is to load driver
> > when the type specified in DT has same/compatible register layout but
> > battery identifies differently.
> > 
> > So for one feature we want to ignore DT specified type and use battery
> > itself for identification and for second feature to ignore battery
> > identification and use exclusively the DT type.
> > 
> > Well, both of these features at the same time would be possible only if
> > the driver would contain list of all identifications numbers and mapping
> > table to driver BQ27XXX constants. Maybe completing this list would be a
> > good job for AI to parse all TI PDF documents and extract identifiers?
> 
> I'll give it a run. Could make sense here since datasheets are public.

IMHO it was probably a wrong change to throw an error and stops loading
the driver if the unknown battery was detected. Because this is what
caused your issue. And without having the whole list and autodetection
this can happen also for other cases for these two types specified in
device tree.

> > 
> > And why it is needed to put warning about "Non-genuine fuel gauge detected"?
> > If the driver recognize and supports it, then it is not a warning anymore.
> 
> We must report to the user. Non-genuine parts may have issues and
> imperfections which original parts don't have.
> 
> There is POWER_SUPPLY_PROP_AUTHENTIC, but that's not enough as user-space
> not actively using it. I would consider dropping this warning, when daily
> driven userspace such as GNOME, KDE, etc., implement some service menu,
> where aftermarket parts are clearly visible to the user.
> 
> David

Kernel dmesg is not a reporting service to user about such issues.

Also how we are sure that the battery monitor chip is not genuine?
From past we know that TI is producing customer specific chips, it
happen for customer Nokia in the past. And all this new logic would mark
also fully genuine chips as non-genuine, just because they would have
different identification number.

Instead of words like "non-genuine", we could rather print a notice
message to dmesg about the identification of that battery. And that
would be even more useful message for debugging purposes, because we
would know exact type, not just vague "non-genuine".
