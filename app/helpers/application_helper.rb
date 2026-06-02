module ApplicationHelper
  def avatar_for(user, size_class: "h-8 w-8")
    if user.avatar.attached?
      image_tag user.avatar, class: "#{size_class} rounded-full object-cover", alt: user.username
    else
      tag.div(
        user.username.first.upcase,
        class: "#{size_class} flex shrink-0 items-center justify-center rounded-full bg-neutral-200 text-sm font-semibold text-neutral-600"
      )
    end
  end

  def time_ago(datetime)
    distance = Time.current - datetime
    if distance < 1.hour
      "#{(distance / 60).floor}m"
    elsif distance < 1.day
      "#{(distance / 1.hour).floor}h"
    elsif distance < 1.week
      "#{(distance / 1.day).floor}d"
    else
      "#{(distance / 1.week).floor}w"
    end
  end

  def format_likes(count)
    count >= 1_000_000 ? "#{(count / 1_000_000.0).round(1)}M" :
      count >= 10_000 ? "#{(count / 1_000.0).round(1)}K" :
      count.to_s
  end
end
